import os
import sys
import json
import base64
import gzip
import time
import urllib3
import requests
import binascii
import asyncio
import aiohttp
import threading
import pickle
import random
from io import BytesIO
from datetime import datetime, timezone
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor

from Crypto.Cipher import AES
from Crypto.Util.Padding import pad
from google.protobuf.json_format import MessageToJson
from flask import Flask, request, jsonify
from requests.adapters import HTTPAdapter
from urllib3.util.retry import Retry

try:
    import orjson
    def _json_loads(s): return orjson.loads(s)
    def _json_dumps(o): return orjson.dumps(o).decode('utf-8')
    JSON_FAST = True
except ImportError:
    def _json_loads(s): return json.loads(s)
    def _json_dumps(o): return json.dumps(o)
    JSON_FAST = False

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

# শুধু দরকারি ফাইলগুলো ইমপোর্ট করা হচ্ছে
import MajoRLoGinrEs_pb2
import like_pb2
import like_count_pb2
import uid_generator_pb2

app = Flask(__name__)
urllib3.disable_warnings(urllib3.exceptions.InsecureRequestWarning)

# ============================================================
# ⚡ PERFORMANCE TUNING (Vercel-এর জন্য একটু কমিয়ে দেওয়া হলো)
# ============================================================
MAX_CONCURRENT_TOKENS   = 30  # Vercel-এ 60 দিলে memory limit বা timeout হতে পারে
MAX_CONCURRENT_LIKES    = 50  # Vercel-এ 80 দিলে স্লো হতে পারে

TOKEN_TIMEOUT_TOTAL     = 10
TOKEN_MAX_ATTEMPTS      = 2
TOKEN_RETRY_SLEEP       = 0.3

OAUTH_TIMEOUT_TOTAL     = 15
LIKE_TIMEOUT_TOTAL      = 5
LIKE_TIMEOUT_CONNECT    = 2

CHECK_TOKEN_PARALLEL    = 3
PROGRESS_EVERY          = 50

TOKEN_EXPIRY_HOURS      = 5

# ============================================================
# CONFIG — MajorLogin
# ============================================================
MajorLoginHost  = "loginbp.ppmainecoonghj.com"
MajorLoginPath  = "/MajorLogin"
FreeFireVersion = "OB55"

GUEST_URL     = "https://ffmconnect.live.gop.garenanow.com/api/v2/oauth/guest/token:grant"
CLIENT_ID     = 100067
CLIENT_SECRET = "2ee44819e9b4598845141067b281621874d0d5d7af9d8f7e00c1e54715b7d1e3"

AES_KEY = bytes([89, 103, 38, 116, 99, 37, 68, 69, 117, 104, 54, 37, 90, 99, 94, 56])
AES_IV  = bytes([54, 111, 121, 90, 68, 114, 50, 50, 69, 51, 121, 99, 104, 106, 77, 37])

RESPONSE_HEADER_LEN = 64
DEFAULT_REGION      = "BD"
DEFAULT_LANG        = "bn"

# ============================================================
# GLOBAL EXECUTORS & SESSIONS
# ============================================================
MAJOR_LOGIN_EXECUTOR = ThreadPoolExecutor(
    max_workers=MAX_CONCURRENT_TOKENS * 2, # Vercel-এ থ্রেড কমিয়ে 2x করা হলো
    thread_name_prefix="majorlogin",
)

_major_login_session = requests.Session()
_major_login_session.verify = False
_adapter = HTTPAdapter(
    pool_connections=MAX_CONCURRENT_TOKENS * 2,
    pool_maxsize=MAX_CONCURRENT_TOKENS * 2,
    max_retries=Retry(total=0),
)
_major_login_session.mount("https://", _adapter)
_major_login_session.mount("http://", _adapter)

# ============================================================
# STORAGE / KEYS (Vercel-এ file save কাজ করবে না, তাই /tmp ব্যবহার)
# ============================================================
_default_storage = "/tmp" if os.environ.get("VERCEL") else os.path.join(os.path.dirname(os.path.abspath(__file__)), "data")
STORAGE_DIR = os.environ.get("STORAGE_DIR", _default_storage)
os.makedirs(STORAGE_DIR, exist_ok=True)

KEY_LIKE1 = os.environ.get("KEY_LIKE1", "shappno_codexx")

TOKEN_CACHE = {}
FAILED_TOKENS = {}
TOKEN_LOCK = threading.Lock()

tracker = defaultdict(lambda: [0, 0])
liked_cache = defaultdict(set)
TRACKER_LOCK = threading.Lock()

BANGLADESH_OFFSET = 6 * 3600

# ============================================================
# PERSISTENT STORAGE
# ============================================================
def save_data():
    try:
        os.makedirs(STORAGE_DIR, exist_ok=True)
        with TRACKER_LOCK:
            with open(f'{STORAGE_DIR}/tracker_data.pkl', 'wb') as f:
                pickle.dump(dict(tracker), f)
            with open(f'{STORAGE_DIR}/liked_cache.pkl', 'wb') as f:
                pickle.dump({k: list(v) for k, v in liked_cache.items()}, f)
            with open(f'{STORAGE_DIR}/token_cache.pkl', 'wb') as f:
                pickle.dump(dict(TOKEN_CACHE), f)
            with open(f'{STORAGE_DIR}/failed_tokens.pkl', 'wb') as f:
                pickle.dump(dict(FAILED_TOKENS), f)
    except Exception as e:
        print(f"Error saving data (Vercel read-only filesystem?): {e}")

def load_data():
    global tracker, liked_cache, TOKEN_CACHE, FAILED_TOKENS
    try:
        os.makedirs(STORAGE_DIR, exist_ok=True)
        if os.path.exists(f'{STORAGE_DIR}/tracker_data.pkl'):
            with open(f'{STORAGE_DIR}/tracker_data.pkl', 'rb') as f:
                tracker.update(pickle.load(f))
        if os.path.exists(f'{STORAGE_DIR}/liked_cache.pkl'):
            with open(f'{STORAGE_DIR}/liked_cache.pkl', 'rb') as f:
                for k, v in pickle.load(f).items():
                    liked_cache[k] = set(v)
        if os.path.exists(f'{STORAGE_DIR}/token_cache.pkl'):
            with open(f'{STORAGE_DIR}/token_cache.pkl', 'rb') as f:
                TOKEN_CACHE.update(pickle.load(f))
        if os.path.exists(f'{STORAGE_DIR}/failed_tokens.pkl'):
            with open(f'{STORAGE_DIR}/failed_tokens.pkl', 'rb') as f:
                FAILED_TOKENS.update(pickle.load(f))
        print(f"✅ Data loaded: {len(TOKEN_CACHE)} tokens")
    except Exception as e:
        print(f"Error loading data: {e}")

# ============================================================
# LOAD ACCOUNTS — LIKE (TXT format, uid:password)
# ============================================================
def load_accounts(server_name):
    try:
        base_dir = os.path.dirname(os.path.abspath(__file__))
        fname = "account_ind.txt" if server_name in {"IND","BR","US","SAC","NA"} else "account_bd.txt"
        filename = os.path.join(base_dir, fname)
        
        if not os.path.exists(filename):
            print(f"⚠️ File not found: {filename}")
            return []

        accounts = []
        seen_uids = set()

        with open(filename, "r", encoding='utf-8') as f:
            for line in f:
                line = line.strip()
                if not line or line.startswith('#'):
                    continue
                if ':' in line:
                    parts = line.split(':', 1)
                    uid, password = parts[0].strip(), parts[1].strip()
                    if uid and password and uid.isdigit() and uid not in seen_uids:
                        seen_uids.add(uid)
                        accounts.append({"uid": uid, "password": password})

        print(f"Loaded {len(accounts)} accounts from {filename}")
        return accounts
    except Exception as e:
        print(f"Error loading accounts: {e}")
        return []

# ============================================================
# PROTOBUF ENCODER
# ============================================================
def encode_varint(num: int) -> bytes:
    out = []
    while True:
        b = num & 0x7F
        num >>= 7
        if num:
            b |= 0x80
        out.append(b)
        if not num:
            break
    return bytes(out)

def create_field(num, val):
    if isinstance(val, bool):
        return encode_varint((num << 3) | 0) + encode_varint(int(val))
    if isinstance(val, int):
        return encode_varint((num << 3) | 0) + encode_varint(val)
    if isinstance(val, (str, bytes)):
        v = val.encode() if isinstance(val, str) else val
        return encode_varint((num << 3) | 2) + encode_varint(len(v)) + v
    if isinstance(val, dict):
        nested = create_packet(val)
        return encode_varint((num << 3) | 2) + encode_varint(len(nested)) + nested
    return b""

def create_packet(fields: dict) -> bytes:
    return b"".join(create_field(k, v) for k, v in fields.items())

def encrypt_api(plain_hex: str) -> str:
    plain = bytes.fromhex(plain_hex)
    cipher = AES.new(AES_KEY, AES.MODE_CBC, AES_IV)
    return cipher.encrypt(pad(plain, AES.block_size)).hex()

def _aes_decrypt(data: bytes) -> bytes:
    try:
        cipher = AES.new(AES_KEY, AES.MODE_CBC, AES_IV)
        dec = cipher.decrypt(data)
        padlen = dec[-1]
        if 1 <= padlen <= 16 and all(b == padlen for b in dec[-padlen:]):
            dec = dec[:-padlen]
        return dec
    except Exception:
        return b""

def decode_response(resp: bytes):
    def _try_parse(blob):
        if not blob: return None
        try:
            m = MajoRLoGinrEs_pb2.MajorLoginRes()
            m.ParseFromString(blob)
            if m.account_id > 0 and (m.lock_region or m.noti_region or m.token):
                return m
        except Exception:
            pass
        return None

    m = _try_parse(resp)
    if m: return m, "plaintext proto", resp
    if len(resp) > RESPONSE_HEADER_LEN:
        m = _try_parse(resp[RESPONSE_HEADER_LEN:])
        if m: return m, f"plaintext (skip {RESPONSE_HEADER_LEN}B)", resp[RESPONSE_HEADER_LEN:]
    if len(resp) >= 16 and len(resp) % 16 == 0:
        dec = _aes_decrypt(resp)
        if dec:
            m = _try_parse(dec)
            if m: return m, "AES-CBC", dec
            if len(dec) > RESPONSE_HEADER_LEN:
                m = _try_parse(dec[RESPONSE_HEADER_LEN:])
                if m: return m, f"AES-CBC (skip {RESPONSE_HEADER_LEN}B)", dec[RESPONSE_HEADER_LEN:]
    return None, "unknown", resp

def decode_jwt(token: str) -> dict:
    try:
        if not token or not isinstance(token, str): return {}
        parts = token.split(".")
        if len(parts) != 3: return {}
        payload_b64 = parts[1] + "=" * (-len(parts[1]) % 4)
        raw = base64.urlsafe_b64decode(payload_b64)
        return _json_loads(raw.decode("utf-8"))
    except Exception:
        return {}

def build_major_login_body(access_token, open_id, region=DEFAULT_REGION, lang=DEFAULT_LANG) -> bytes:
    fields = {
        3: datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M:%S"),
        4: "free fire", 5: 1, 7: "1.132.21",
        8: "Android OS 15 / API-35 (AP3A.240905.015.A2/A15.0.33.0.VGWMIXM)",
        9: "Handheld", 10: "Robi", 11: "WIFI",
        12: 1639, 13: 720, 14: "320", 15: "ARM64 FP ASIMD AES | 1820 | 8",
        16: 3794, 17: "Mali-G57",
        18: "OpenGL ES 3.2 v1.r49p1-04eac0.c82d7dfafb554e451d70465a9a21fa98",
        19: "Google|f2e2780d-889e-48dc-8895-694577b25098",
        20: "37.111.214.254", 21: lang, 22: open_id, 23: "4", 24: "Handheld",
        25: "Xiaomi 25028RN03A", 26: region, 29: access_token, 30: 1,
        41: "Robi", 42: "WIFI",
        57: "7428b253defc164018c604a1ebbfebdf",
        60: 50839, 61: 12427, 62: 1325, 64: 12555, 65: 50839, 66: 12555, 67: 50839,
        73: 2, 74: "/data/app/~~OzuwJyb-yMDTzeAAgAnMSQ==/com.dts.freefireth-T86yvy51mxKWTW0ZF6A5bQ==/lib/arm64",
        76: 1,
        77: "b8e0cd5e295eee42f5860d3c86e483dd|/data/app/~~OzuwJyb-yMDTzeAAgAnMSQ==/com.dts.freefireth-T86yvy51mxKWTW0ZF6A5bQ==/base.apk",
        78: 3, 79: 2, 81: "64", 83: "2019121229", 85: 3, 86: "OpenGLES2", 87: 8191, 88: 4, 92: 10524,
        93: "android",
        94: "KqsHT1hX/Cv0aukSA+i7dtXMaoAhsdGJM7Q/1SnuOvzmTztgbgFBduYuRhN2BnVWpseYRgW9zyONGzRxpfhAA6m/BSJkPxcX/l0IYiD+uZSYQXsf",
        95: 111207, 96: '{"cur_rate":[60,90,120],"support_etc2":false}', 97: 1, 98: 1, 99: "4", 100: "4",
        102: bytes.fromhex("4552464307555b5433"), 104: 96475, 105: 1,
        106: "https://dl-bs.ggpolarbear.com/live/ABHotUpdates/|https://core-bs.ggpolarbear.com/live/ABHotUpdates/|ac2c27398b1d5d95a4b6b6e04fa94066",
        107: "1.7808b26c4b1c200c",
    }
    return create_packet(fields)

# ============================================================
# MAJOR LOGIN — token generation (OAuth + MajorLogin)
# ============================================================
async def _async_oauth(session, uid, password):
    headers = {
        "User-Agent": "GarenaMSDK/4.0.42(M2006C3LII ;Android 10;en;IN;app 1.126.2 2019120816;)",
        "Accept": "application/json",
        "Content-Type": "application/json; charset=utf-8",
    }
    payload = {
        "client_id": CLIENT_ID, "client_secret": CLIENT_SECRET, "client_type": 2,
        "password": password, "response_type": "token", "uid": int(uid),
    }
    try:
        async with session.post(
            GUEST_URL, headers=headers, json=payload,
            timeout=aiohttp.ClientTimeout(total=OAUTH_TIMEOUT_TOTAL, connect=3)
        ) as r:
            if r.status == 200:
                j = await r.json()
                if j.get("code") == 0:
                    d = j.get("data", {}) or {}
                    return d.get("access_token"), d.get("open_id")
    except Exception:
        pass
    return None, None

def _sync_major_login(access_token, open_id, region=DEFAULT_REGION, lang=DEFAULT_LANG):
    try:
        plaintext = build_major_login_body(access_token, open_id, region, lang)
        body = bytes.fromhex(encrypt_api(plaintext.hex()))
        r = _major_login_session.post(
            f"https://{MajorLoginHost}{MajorLoginPath}",
            data=body,
            headers={
                'User-Agent': 'UnityPlayer/2018.4.12f1 (UnityWebRequest/1.0, libcurl/8.5.0-DEV)',
                'Accept': '*/*',
                'Accept-Encoding': 'deflate, gzip',
                'Authorization': 'Bearer',
                'X-Ga': 'v1 1',
                'X-Ga-Sv': str(int(time.time())),
                'Releaseversion': FreeFireVersion,
                'Content-Type': 'application/x-www-form-urlencoded',
                'X-Unity-Version': '2018.4.12f1',
            },
            timeout=TOKEN_TIMEOUT_TOTAL,
        )
        if r.status_code in (200, 201):
            raw = r.content
            if r.headers.get("Content-Encoding") == "gzip":
                with gzip.GzipFile(fileobj=BytesIO(raw)) as f:
                    raw = f.read()
            return raw, None
        return None, f"HTTP {r.status_code}"
    except Exception as e:
        return None, str(e)

async def generate_jwt_token(session, uid, password, region=DEFAULT_REGION, lang=DEFAULT_LANG):
    loop = asyncio.get_event_loop()
    for attempt in range(TOKEN_MAX_ATTEMPTS):
        try:
            at, oid = await _async_oauth(session, uid, password)
            if not at or not oid:
                if attempt < TOKEN_MAX_ATTEMPTS - 1:
                    await asyncio.sleep(TOKEN_RETRY_SLEEP)
                continue

            raw, err = await loop.run_in_executor(
                MAJOR_LOGIN_EXECUTOR, _sync_major_login, at, oid, region, lang
            )
            if not raw:
                if attempt < TOKEN_MAX_ATTEMPTS - 1:
                    await asyncio.sleep(TOKEN_RETRY_SLEEP)
                continue

            res, mode, _ = decode_response(raw)
            if not res or not res.token:
                if attempt < TOKEN_MAX_ATTEMPTS - 1:
                    await asyncio.sleep(TOKEN_RETRY_SLEEP)
                continue

            token = res.token
            try:
                payload = decode_jwt(token)
                exp = payload.get("exp", int(time.time()) + (TOKEN_EXPIRY_HOURS * 3600))
            except Exception:
                exp = int(time.time()) + (TOKEN_EXPIRY_HOURS * 3600)

            expires_at = datetime.fromtimestamp(exp, tz=timezone.utc)
            TOKEN_CACHE[uid] = {"token": token, "expires_at": expires_at}
            if uid in FAILED_TOKENS:
                del FAILED_TOKENS[uid]
            return token

        except asyncio.TimeoutError:
            pass
        except aiohttp.ClientError:
            pass
        except Exception:
            pass

        if attempt < TOKEN_MAX_ATTEMPTS - 1:
            await asyncio.sleep(TOKEN_RETRY_SLEEP)

    FAILED_TOKENS[uid] = {'timestamp': time.time()}
    return None

# ============================================================
# ⚡ TWO-PHASE BATCH TOKEN GENERATION
# ============================================================
async def generate_tokens_batch(accounts, region=DEFAULT_REGION, lang=DEFAULT_LANG):
    if not accounts:
        return {}

    total = len(accounts)
    print(f"🔥 {total} accounts → 2-phase token gen (OAuth + MajorLogin)")

    # ========== PHASE 1: সব OAuth parallel ==========
    oauth_results = {}
    sem_oauth = asyncio.Semaphore(MAX_CONCURRENT_TOKENS)

    connector_oauth = aiohttp.TCPConnector(
        limit=MAX_CONCURRENT_TOKENS * 2,
        limit_per_host=MAX_CONCURRENT_TOKENS * 2,
        ttl_dns_cache=1800,
        enable_cleanup_closed=True,
        force_close=False,
        keepalive_timeout=60,
    )

    start = time.time()
    oauth_done = {"n": 0, "ok": 0}

    async with aiohttp.ClientSession(connector=connector_oauth) as session:
        async def do_oauth(acc):
            async with sem_oauth:
                at, oid = await _async_oauth(session, acc['uid'], acc['password'])
                oauth_done["n"] += 1
                if at and oid:
                    oauth_results[acc['uid']] = (at, oid)
                    oauth_done["ok"] += 1
                if oauth_done["n"] % PROGRESS_EVERY == 0:
                    print(f"  [OAuth] {oauth_done['n']}/{total} "
                          f"(ok: {oauth_done['ok']}) ({round(time.time()-start,1)}s)")
                return (acc['uid'], at, oid)

        tasks = [asyncio.create_task(do_oauth(acc)) for acc in accounts]

        failed_oauth_uids = []
        for fut in asyncio.as_completed(tasks):
            try:
                uid, at, oid = await fut
                if not (at and oid):
                    failed_oauth_uids.append(uid)
            except Exception:
                pass

        if failed_oauth_uids:
            print(f"🔄 Retrying {len(failed_oauth_uids)} failed OAuth...")
            uid_to_acc = {acc['uid']: acc for acc in accounts}
            retry_tasks = [
                asyncio.create_task(do_oauth(uid_to_acc[uid]))
                for uid in failed_oauth_uids if uid in uid_to_acc
            ]
            for fut in asyncio.as_completed(retry_tasks):
                try: await fut
                except Exception: pass

    oauth_elapsed = round(time.time() - start, 2)
    print(f"✅ OAuth done: {len(oauth_results)}/{total} in {oauth_elapsed}s")

    if not oauth_results:
        print("❌ No OAuth success — aborting")
        return {}

    # ========== PHASE 2: সব MajorLogin parallel ==========
    tokens = {}
    sem_major = asyncio.Semaphore(MAX_CONCURRENT_TOKENS)
    major_start = time.time()
    major_done = {"n": 0, "ok": 0}

    loop = asyncio.get_event_loop()

    async def do_major(uid, at, oid):
        async with sem_major:
            try:
                raw, err = await loop.run_in_executor(
                    MAJOR_LOGIN_EXECUTOR, _sync_major_login, at, oid, region, lang
                )
                major_done["n"] += 1
                if raw:
                    res, mode, _ = decode_response(raw)
                    if res and res.token:
                        token = res.token
                        try:
                            payload = decode_jwt(token)
                            exp = payload.get("exp", int(time.time()) + (TOKEN_EXPIRY_HOURS * 3600))
                        except Exception:
                            exp = int(time.time()) + (TOKEN_EXPIRY_HOURS * 3600)

                        expires_at = datetime.fromtimestamp(exp, tz=timezone.utc)
                        TOKEN_CACHE[uid] = {"token": token, "expires_at": expires_at}
                        if uid in FAILED_TOKENS:
                            del FAILED_TOKENS[uid]
                        tokens[uid] = token
                        major_done["ok"] += 1
                        if major_done["n"] % PROGRESS_EVERY == 0:
                            print(f"  [Major] {major_done['n']}/{len(oauth_results)} "
                                  f"(ok: {major_done['ok']}) ({round(time.time()-major_start,1)}s)")
                        return True
                FAILED_TOKENS[uid] = {'timestamp': time.time()}
                return False
            except Exception:
                FAILED_TOKENS[uid] = {'timestamp': time.time()}
                return False

    major_tasks = [
        asyncio.create_task(do_major(uid, at, oid))
        for uid, (at, oid) in oauth_results.items()
    ]
    for fut in asyncio.as_completed(major_tasks):
        try: await fut
        except Exception: pass

    major_elapsed = round(time.time() - major_start, 2)
    total_elapsed = round(time.time() - start, 2)
    print(f"✅ MajorLogin done: {len(tokens)}/{len(oauth_results)} in {major_elapsed}s")
    print(f"🎉 Total: {len(tokens)}/{total} tokens in {total_elapsed}s "
          f"(OAuth {oauth_elapsed}s + Major {major_elapsed}s)")
    return tokens

# ============================================================
# LIKE SENDING
# ============================================================
async def send_like(session, encrypted_uid, token, url):
    try:
        edata = bytes.fromhex(encrypted_uid)
        headers = {
            'User-Agent': "Dalvik/2.1.0 (Linux; U; Android 9; ASUS_Z01QD Build/PI)",
            'Authorization': f"Bearer {token}",
            'Content-Type': "application/x-www-form-urlencoded",
            'X-GA': "v1 1", 'ReleaseVersion': FreeFireVersion
        }
        async with session.post(
            url, data=edata, headers=headers,
            timeout=aiohttp.ClientTimeout(total=LIKE_TIMEOUT_TOTAL, connect=LIKE_TIMEOUT_CONNECT)
        ) as response:
            return response.status
    except Exception:
        return 500

async def send_likes_batch(target_uid, encrypted_uid, accounts_with_tokens, url):
    if not accounts_with_tokens:
        return 0, 0
    semaphore = asyncio.Semaphore(MAX_CONCURRENT_LIKES)
    successful = 0
    failed = 0
    connector = aiohttp.TCPConnector(
        limit=MAX_CONCURRENT_LIKES * 3,
        limit_per_host=MAX_CONCURRENT_LIKES * 3,
        ttl_dns_cache=1800,
        enable_cleanup_closed=True,
        force_close=False,
        keepalive_timeout=60,
        use_dns_cache=True,
    )
    async with aiohttp.ClientSession(connector=connector) as session:
        async def send_one(acc, token):
            nonlocal successful, failed
            status = await send_like(session, encrypted_uid, token, url)
            if status == 200:
                with TRACKER_LOCK:
                    liked_cache[target_uid].add(acc['uid'])
                successful += 1
            else:
                failed += 1
        async def limited(acc, token):
            async with semaphore:
                await send_one(acc, token)
        tasks = [asyncio.create_task(limited(acc, tok)) for acc, tok in accounts_with_tokens]
        for fut in asyncio.as_completed(tasks):
            try: await fut
            except Exception: pass
    return successful, failed

async def send_all_likes(target_uid, server_name, url, accounts, encrypted_uid):
    if not accounts:
        return {'success': 0, 'failed': 0, 'total': 0, 'already_liked': 0}

    with TRACKER_LOCK:
        already_liked = liked_cache.get(target_uid, set())
        fresh = [acc for acc in accounts if acc['uid'] not in already_liked]

    print(f"Total: {len(accounts)}, Fresh: {len(fresh)}, Already liked: {len(already_liked)}")
    if not fresh:
        return {'success': 0, 'failed': 0, 'total': len(accounts),
                'already_liked': len(already_liked), 'fresh_used': 0}

    random.shuffle(fresh)
    need_tokens = []
    have_tokens = []
    for acc in fresh:
        if acc['uid'] in TOKEN_CACHE:
            cached = TOKEN_CACHE[acc['uid']]
            remaining = (cached["expires_at"] - datetime.now(timezone.utc)).total_seconds()
            if remaining > 0:
                have_tokens.append((acc, cached["token"]))
                continue
        need_tokens.append(acc)

    print(f"📊 Valid tokens: {len(have_tokens)} | Need: {len(need_tokens)}")

    tokens_dict = {}
    if need_tokens:
        print(f"🔄 Generating {len(need_tokens)} tokens...")
        region = server_name if server_name in {"IND","BR","US","SAC","NA"} else "BD"
        tokens_dict = await generate_tokens_batch(need_tokens, region=region)
        save_data()

    all_ready = list(have_tokens)
    for acc in fresh:
        if acc['uid'] in tokens_dict and tokens_dict[acc['uid']]:
            all_ready.append((acc, tokens_dict[acc['uid']]))

    print(f"✅ {len(all_ready)} accounts ready")
    if not all_ready:
        return {'success': 0, 'failed': len(fresh), 'total': len(accounts)}

    print(f"🚀 Sending {len(all_ready)} likes (limit {MAX_CONCURRENT_LIKES})...")
    start = time.time()
    successful, failed = await send_likes_batch(target_uid, encrypted_uid, all_ready, url)
    print(f"✅ Likes: {successful} ok, {failed} failed in {round(time.time()-start,2)}s")

    save_data()
    return {
        'success': successful, 'failed': failed, 'total': len(accounts),
        'already_liked': len(already_liked), 'fresh_used': len(all_ready)
    }

def get_valid_token_sync(uid):
    if uid in TOKEN_CACHE:
        cached = TOKEN_CACHE[uid]
        remaining = (cached["expires_at"] - datetime.now(timezone.utc)).total_seconds()
        if remaining > 0:
            return cached["token"]
    return None

# ============================================================
# AES / PROTOBUF (like system)
# ============================================================
def encrypt_message(plaintext):
    key = b'Yg&tc%DEuh6%Zc^8'
    iv = b'6oyZDr22E3ychjM%'
    cipher = AES.new(key, AES.MODE_CBC, iv)
    padded = pad(plaintext, AES.block_size)
    return binascii.hexlify(cipher.encrypt(padded)).decode('utf-8')

def enc(uid):
    message = uid_generator_pb2.uid_generator()
    message.krishna_ = int(uid)
    message.teamXdarks = 1
    return encrypt_message(message.SerializeToString())

def decode_protobuf(binary):
    try:
        items = like_count_pb2.Info()
        items.ParseFromString(binary)
        return items
    except Exception:
        return None

def get_player_info(encrypted_uid, server_name, token):
    if server_name == "IND":
        url = "https://client.ind.freefiremobile.com/GetPlayerPersonalShow"
    elif server_name in {"BR","US","SAC","NA"}:
        url = "https://client.us.freefiremobile.com/GetPlayerPersonalShow"
    else:
        url = "https://clientbp.ppmainecoonghj.com/GetPlayerPersonalShow"

    headers = {
        'User-Agent': "Dalvik/2.1.0 (Linux; U; Android 9; ASUS_Z01QD Build/PI)",
        'Authorization': f"Bearer {token}",
        'Content-Type': "application/x-www-form-urlencoded",
        'X-GA': "v1 1", 'ReleaseVersion': FreeFireVersion
    }
    try:
        r = requests.post(url, data=bytes.fromhex(encrypted_uid), headers=headers, verify=False, timeout=8)
        if r.status_code != 200:
            print(f"❌ GetPlayerInfo {r.status_code}")
            return None
        return decode_protobuf(r.content)
    except Exception as e:
        print(f"❌ Request Exception: {e}")
        return None

# ============================================================
# MAIN LIKE REQUEST
# ============================================================
def process_like_request(uid, server_name, client_ip, api_key=None):
    if api_key != KEY_LIKE1:
        return jsonify({"error": "Invalid API Key"}), 403
    if not uid or not server_name:
        return jsonify({"error": "UID and server_name required"}), 400

    valid_servers = ["IND","BR","US","SAC","NA","BD","RU","ME","ID"]
    if server_name not in valid_servers:
        return jsonify({"error": f"Invalid server. Use: {valid_servers}"}), 400

    accounts = load_accounts(server_name)
    if not accounts:
        return jsonify({"error": f"No accounts for {server_name}."}), 500

    check_token = None
    for account in accounts:
        tok = get_valid_token_sync(account['uid'])
        if tok:
            check_token = tok
            break

    if not check_token:
        async def _check_parallel():
            connector = aiohttp.TCPConnector(limit=CHECK_TOKEN_PARALLEL * 2, ttl_dns_cache=1800)
            region = server_name if server_name in {"IND","BR","US","SAC","NA"} else "BD"
            async with aiohttp.ClientSession(connector=connector) as sess:
                tasks = [
                    asyncio.create_task(generate_jwt_token(sess, a['uid'], a['password'], region))
                    for a in accounts[:CHECK_TOKEN_PARALLEL]
                ]
                try:
                    for fut in asyncio.as_completed(tasks):
                        try:
                            tok = await fut
                            if tok:
                                for t in tasks:
                                    if not t.done(): t.cancel()
                                return tok
                        except Exception:
                            pass
                finally:
                    for t in tasks:
                        if not t.done(): t.cancel()
                return None
        check_token = asyncio.run(_check_parallel())

    if not check_token:
        return jsonify({"error": "Token generation failed."}), 500

    encrypted_uid = enc(uid)
    before = get_player_info(encrypted_uid, server_name, check_token)
    if before is None:
        return jsonify({"error": "Invalid UID or server"}), 200

    try:
        before_data = _json_loads(MessageToJson(before))
        before_like = int(before_data['AccountInfo'].get('Likes', 0))
    except Exception:
        return jsonify({"error": "Data parsing failed"}), 200

    if server_name == "IND":
        like_url = "https://client.ind.freefiremobile.com/LikeProfile"
    elif server_name in {"BR","US","SAC","NA"}:
        like_url = "https://client.us.freefiremobile.com/LikeProfile"
    else:
        like_url = "https://clientbp.ppmainecoonghj.com/LikeProfile"

    like_msg = like_pb2.like()
    like_msg.uid = int(uid)
    like_msg.region = server_name
    encrypted_like_payload = encrypt_message(like_msg.SerializeToString())
    asyncio.run(send_all_likes(uid, server_name, like_url, accounts, encrypted_like_payload))

    after = get_player_info(encrypted_uid, server_name, check_token)
    if after is None:
        return jsonify({"error": "Could not verify likes."}), 200

    try:
        after_data = _json_loads(MessageToJson(after))
        after_like = int(after_data['AccountInfo']['Likes'])
        player_id = int(after_data['AccountInfo']['UID'])
        player_name = str(after_data['AccountInfo']['PlayerNickname'])
        like_given = after_like - before_like

        if like_given > 0:
            with TRACKER_LOCK:
                tracker[client_ip][0] += 1
        save_data()

        return jsonify({
            "success": True,
            "LikesGivenByAPI": like_given,
            "LikesafterCommand": after_like,
            "LikesbeforeCommand": before_like,
            "PlayerNickname": player_name,
            "UID": player_id,
            "status": 1 if like_given > 0 else 2
        })
    except Exception as e:
        return jsonify({"error": str(e), "status": 0}), 500

# ============================================================
# ENDPOINTS
# ============================================================
@app.route('/like', methods=['GET'])
def handle_like1():
    return process_like_request(
        request.args.get("uid"),
        request.args.get("server_name", "").upper(),
        request.remote_addr, api_key=request.args.get("key")
    )

# ============================================================
# ============================================================
load_data()

if __name__ == "__main__":
    port = int(os.environ.get("PORT", 5900))
    print(f"🔥 SHAPPNO LIKE API running on port {port}")
    app.run(host="0.0.0.0", port=port, debug=False, threaded=True)