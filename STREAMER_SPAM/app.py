#!/usr/bin/env python3
# -*- coding: utf-8 -*-
# AGSxSPAM — Direct Join (No Search, Direct UID Spam)
# Dev: ags_atif
import subprocess, sys, importlib, os, ssl, json, time, random, asyncio, threading, gc, re, struct, base64, socket, secrets
from collections import deque
from datetime import datetime, timedelta
import gzip, http.client, uuid, requests, urllib3
from Crypto.Cipher import AES
from Crypto.Util.Padding import pad, unpad
from http.server import HTTPServer, BaseHTTPRequestHandler
from urllib.parse import parse_qs, urlparse
import aiohttp, jwt
from rich.console import Console
from rich.panel import Panel
from cfonts import render

from xC4 import (
    create_auth_token_chat, create_auth_token_online,
    DeCode_PackEt, ArA_CoLor,
    Mahir_Room_packet, Mahir_Room_packet_type3,
    Mahir_Room_packet_type4, Mahir_Channel_packet,
    exit_packet,
)

urllib3.disable_warnings(urllib3.exceptions.InsecureRequestWarning)
console = Console()

# ========== LOG BUFFER ==========
log_buffer = deque(maxlen=800)
log_lock = threading.Lock()
_orig_console_print = console.print

def _patched_console_print(*args, **kwargs):
    try: _orig_console_print(*args, **kwargs)
    except Exception: pass
    try:
        text = " ".join(str(a) for a in args)
        text = re.sub(r'\[/?[a-zA-Z0-9_#= ]+\]', '', text)
        ts = datetime.now().strftime("%H:%M:%S")
        with log_lock: log_buffer.append(f"[{ts}] {text}")
    except Exception: pass

console.print = _patched_console_print

# ================================================================
# AUTO UPDATE
# ================================================================
try:
    from google_play_scraper import app as _gps_app
    _GPS_AVAILABLE = True
except Exception:
    _GPS_AVAILABLE = False

DYNAMIC_SERVER_URL = CURRENT_OB = FREEFIRE_VERSION_NAME = STORE_VERSION = login_url = ob = version = ""

def AuToUpDaTE(max_retries=6, retry_delay=5):
    if not _GPS_AVAILABLE:
        console.print("[bold red]❌ google-play-scraper missing[/bold red]"); sys.exit(1)
    for attempt in range(1, max_retries + 1):
        try:
            data = _gps_app('com.dts.freefireth', lang="fr", country='CA')
            store_version = data.get("version")
            if not store_version: raise RuntimeError("Empty store version")
            api_url = f"https://version.ggwhitehawk.com/live/ver.php?version={store_version}&lang=fr&device=android&channel=android"
            r = requests.get(api_url, timeout=20)
            if r.status_code != 200: raise RuntimeError(f"HTTP {r.status_code}")
            j = r.json()
            su, obv, rp = j.get('server_url'), j.get('latest_release_version'), j.get('remote_version')
            if not all([su, obv, rp]): raise RuntimeError("Missing fields")
            return str(su).strip(), str(obv).strip(), str(rp).strip(), str(store_version).strip()
        except Exception as e:
            console.print(f"[yellow]⚠ Attempt {attempt}: {e}[/yellow]")
            if attempt < max_retries: time.sleep(retry_delay)
            else: sys.exit(1)

_tmp = AuToUpDaTE()
DYNAMIC_SERVER_URL    = _tmp[0].rstrip('/')
CURRENT_OB            = _tmp[1]
FREEFIRE_VERSION_NAME = _tmp[2]
STORE_VERSION         = _tmp[3]
login_url = DYNAMIC_SERVER_URL
ob = CURRENT_OB
version = FREEFIRE_VERSION_NAME

console.print(f"""
[bold green]━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🚀 AGSxSPAM — DIRECT ROOM JOIN (NO SEARCH)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📦 OB         : [white]{CURRENT_OB}[/white]
🛒 Store Ver  : [white]{STORE_VERSION}[/white]
🎮 Remote Ver : [white]{FREEFIRE_VERSION_NAME}[/white]
🌐 Server     : [white]{DYNAMIC_SERVER_URL}[/white]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
""")

TIMEOUT = aiohttp.ClientTimeout(total=30)
WEB_CONFIG_FILE = "web_config.json"
ACCOUNTS_FILE = "accounts.txt"
WEBSITE_PASSWORD = "AGSxSPAM"

# ========== TRACKING ==========
running_bots = {}
running_bots_lock = threading.Lock()
bot_status = {}
bot_lock = threading.Lock()
online_count = 0
total_accounts = 0
active_accounts = []
active_lock = threading.Lock()

# Stats
total_joined = 0
total_msgs_sent = 0
stats_lock = threading.Lock()

# ========== CUSTOM ROOM STATE ==========
custom_state = {
    "room_id": None,
    "password": "",
    "spamming": False,
    "bots_in_room": set(),
    "target_room_id": None,
}
custom_lock = threading.Lock()

# ========== SIGNALS ==========
signal_lock = threading.Lock()
_stop_all_flag = False
_offline_all_flag = False
_online_all_flag = False
_stop_spam_flag = False

def set_stop_all(v):
    global _stop_all_flag, _stop_spam_flag
    with signal_lock:
        _stop_all_flag = bool(v)
        if v: _stop_spam_flag = True

def is_stopped():
    with signal_lock: return _stop_all_flag

def set_offline_all(v):
    global _offline_all_flag
    with signal_lock: _offline_all_flag = bool(v)

def is_offline():
    with signal_lock: return _offline_all_flag

def set_online_all(v):
    global _online_all_flag, _stop_all_flag
    with signal_lock:
        _online_all_flag = bool(v)
        if v: _stop_all_flag = False

def is_online_all():
    with signal_lock: return _online_all_flag

def set_stop_spam(v):
    global _stop_spam_flag
    with signal_lock: _stop_spam_flag = bool(v)

def is_spam_stopped():
    with signal_lock: return _stop_spam_flag

# ========== CONFIG ==========
web_config = {
    "spam_delay_sec": 0.05,
    "join_retry_delay_sec": 0.1,
}
web_config_lock = threading.Lock()

def load_web_config():
    try:
        saved = {}
        if os.path.exists(WEB_CONFIG_FILE):
            with open(WEB_CONFIG_FILE, "r", encoding="utf-8") as f: saved = json.load(f)
        with web_config_lock:
            for k, (lo, hi) in {
                "spam_delay_sec": (0.01, 5),
                "join_retry_delay_sec": (0.01, 5),
            }.items():
                v = saved.get(k)
                if isinstance(v, (int, float)) and lo <= float(v) <= hi:
                    web_config[k] = float(v)
        console.print("[bold green]✅ Config Loaded[/bold green]")
    except Exception as e:
        console.print(f"[bold red]Config Load Error: {e}[/bold red]")

def save_web_config():
    try:
        with web_config_lock:
            data = {k: web_config[k] for k in ["spam_delay_sec", "join_retry_delay_sec"]}
        with open(WEB_CONFIG_FILE, "w", encoding="utf-8") as f:
            json.dump(data, f, indent=4)
        return True
    except Exception as e:
        console.print(f"[bold red]Save Error: {e}[/bold red]"); return False

# ========== ACCOUNTS ==========
def load_accounts(file_path=ACCOUNTS_FILE):
    try:
        if not os.path.exists(file_path):
            with open(file_path, "w", encoding="utf-8") as f: f.write("")
            return {}
        with open(file_path, "r", encoding="utf-8") as f: lines = f.readlines()
        accounts = {}
        for raw in lines:
            line = raw.strip()
            if not line or line.startswith("#"): continue
            sep = ":" if ":" in line else ("|" if "|" in line else None)
            if sep is None: continue
            parts = line.split(sep, 1)
            if len(parts) != 2: continue
            uid, pwd = parts[0].strip(), parts[1].strip()
            if uid.isdigit() and pwd: accounts[uid] = pwd
        return accounts
    except Exception: return {}

def save_accounts(accs, file_path=ACCOUNTS_FILE):
    try:
        with open(file_path, "w", encoding="utf-8") as f:
            for uid, pwd in accs.items(): f.write(f"{uid}:{pwd}\n")
        return True
    except Exception: return False

# ========== HELPERS ==========
def read_varint(data, pos):
    result = shift = 0
    while pos < len(data):
        b = data[pos]; pos += 1
        result |= (b & 0x7F) << shift
        if not (b & 0x80): break
        shift += 7
    return result, pos

def parse_pb(data):
    fields = {}; pos = 0; n = len(data)
    while pos < n:
        try: key, pos = read_varint(data, pos)
        except: break
        fn = key >> 3; wt = key & 0x07
        try:
            if wt == 0: val, pos = read_varint(data, pos)
            elif wt == 2:
                ln, pos = read_varint(data, pos); val = data[pos:pos + ln]; pos += ln
            elif wt == 5: val = data[pos:pos + 4]; pos += 4
            elif wt == 1: val = data[pos:pos + 8]; pos += 8
            else: break
        except: break
        fields.setdefault(fn, []).append(val)
    return fields

def extract_player_name(login_data_bytes):
    try:
        fields = parse_pb(login_data_bytes)
        for fn in [4, 3, 5, 6, 22, 29]:
            if fn in fields:
                nv = fields[fn][0]
                if isinstance(nv, (bytes, bytearray)):
                    d = nv.decode('utf-8', errors='ignore')
                    if d and len(d) < 60 and not d.startswith("0OuCe") and not d.startswith("eyJ"):
                        return d
    except: pass
    return None

def Uaa():
    versions = ['5.0.1B2','5.1.0P1','5.2.0B1']
    models = ['SM-A125F','Redmi 9A','POCO M3']
    return f"GarenaMSDK/{random.choice(versions)}({random.choice(models)};Android {random.choice(['11','12','13'])};en-US;USA;)"

Hr = {
    'User-Agent': Uaa(), 'Connection': "Keep-Alive", 'Accept-Encoding': "gzip",
    'Content-Type': "application/x-www-form-urlencoded",
    'X-Unity-Version': "2018.4.11f1", 'X-GA': "v1 1", 'ReleaseVersion': ob
}

def update_bot_info(uid, **kwargs):
    with bot_lock:
        if uid not in bot_status:
            bot_status[uid] = {"guest_uid": uid, "account_uid": "Loading...",
                               "status": "🔄 Initializing...", "last_room_id": "None",
                               "last_active": "N/A", "room_active": False, "cycle": 0}
        bot_status[uid].update(kwargs)

def update_active_account(uid, **kwargs):
    with active_lock:
        for acc in active_accounts:
            if acc['uid'] == uid:
                acc.update(kwargs); return
        active_accounts.append({
            'uid': uid, 'bot_uid': kwargs.get('bot_uid', uid),
            'name': kwargs.get('name', 'Unknown'), 'region': kwargs.get('region', 'BD'),
            'time': datetime.now().strftime('%H:%M:%S'),
            'room_id': kwargs.get('room_id', '—'),
            'room_state': kwargs.get('room_state', 'Idle'),
            'players': kwargs.get('players', '—'),
            'cycle': kwargs.get('cycle', 0),
        })

def remove_active_account(uid):
    global online_count
    with active_lock:
        active_accounts[:] = [a for a in active_accounts if a['uid'] != uid]
        if online_count > 0: online_count -= 1

# ================================================================
# AUTH HELPERS
# ================================================================
async def GeNeRaTeAccAccess(uid, password):
    url = "https://100067.connect.garena.com/oauth/guest/token/grant"
    headers = {"Host":"100067.connect.garena.com","User-Agent":Uaa(),
               "Content-Type":"application/x-www-form-urlencoded","Connection":"close"}
    data = {"uid":uid,"password":password,"response_type":"token","client_type":"2",
            "client_secret":"2ee44819e9b4598845141067b281621874d0d5d7af9d8f7e00c1e54715b7d1e3","client_id":"100067"}
    try:
        async with aiohttp.ClientSession(timeout=TIMEOUT) as session:
            async with session.post(url, headers=headers, data=data) as resp:
                if resp.status != 200: return None, None
                d = await resp.json()
                return d.get("open_id"), d.get("access_token")
    except: return None, None

def encode_varint(value):
    result = []
    if value < 0: value &= (1 << 64) - 1
    while True:
        byte = value & 0x7F; value >>= 7
        if value: byte |= 0x80
        result.append(byte)
        if not value: break
    return bytes(result)

def create_proto(fields):
    packet = bytearray()
    for field, value in fields.items():
        if isinstance(value, dict):
            nested = create_proto(value)
            packet.extend(encode_varint((field << 3) | 2))
            packet.extend(encode_varint(len(nested))); packet.extend(nested)
        elif isinstance(value, int):
            packet.extend(encode_varint((field << 3) | 0)); packet.extend(encode_varint(value))
        elif isinstance(value, str):
            encoded = value.encode('utf-8')
            packet.extend(encode_varint((field << 3) | 2))
            packet.extend(encode_varint(len(encoded))); packet.extend(encoded)
        elif isinstance(value, bytes):
            packet.extend(encode_varint((field << 3) | 2))
            packet.extend(encode_varint(len(value))); packet.extend(value)
    return bytes(packet)

def encrypt_aes(hex_data: str) -> str:
    key = bytes([89, 103, 38, 116, 99, 37, 68, 69, 117, 104, 54, 37, 90, 99, 94, 56])
    iv  = bytes([54, 111, 121, 90, 68, 114, 50, 50, 69, 51, 121, 99, 104, 106, 77, 37])
    return AES.new(key, AES.MODE_CBC, iv).encrypt(pad(bytes.fromhex(hex_data), AES.block_size)).hex()

async def EncRypTMajoRLoGin(open_id, access_token, version_):
    fields = {
        3: str(datetime.now())[:-7], 4: "free fire", 5: 1, 7: str(version_),
        8: "Android OS 11 / API-30 (RP1A.200720.011/230921V810)", 9: "Handheld",
        10: "Grameenphone", 11: "WIFI", 12: 1708, 13: 750, 14: "480",
        15: "ARM64 FP ASIMD AES | 2000 | 8", 16: 5767, 17: "Mali-G52 MC2",
        18: "OpenGL ES 3.2 v1.r26p0-01eac0.f143e3f9482527bbad36b3ec27f93e59",
        19: f"Google|{uuid.uuid4()}", 20: "103.200.36.134",
        21: "en", 22: str(open_id), 23: "4", 24: "Handheld",
        25: "INFINIX MOBILITY LIMITED Infinix X6812", 26: "BD", 29: str(access_token), 30: 1,
        41: "Grameenphone", 42: "WIFI", 57: "7428b253defc164018c604a1ebbfebdf",
        60: 110962, 61: 80611, 62: 1051, 64: 80829, 65: 110962, 66: 80829, 67: 110962, 73: 2,
        74: "/data/app/~~MxBbX9YA6AkFscre_RExgw==/com.dts.freefireth-hLOkTeh1Q46L_oLV4UXQTg==/lib/arm64", 76: 1,
        77: "b8e0cd5e295eee42f5860d3c86e483dd|/data/app/~~MxBbX9YA6AkFscre_RExgw==/com.dts.freefireth-hLOkTeh1Q46L_oLV4UXQTg==/base.apk",
        78: 3, 79: 2, 81: "64", 83: "2019121229", 85: 3, 86: "OpenGLES2", 87: 4095, 88: 4,
        91: {9: 65}, 92: 10508, 93: "android",
        94: "KqsHT76RdsVKvnpkirzc2FQs3eu0OZChfZxMTZn+Rjv06Ri2qeOQkyPcdk5JceWKmXhOFFUPuNy9S8esTr37yCT5piY32iUcehVw0bL4F4lzAmyD",
        95: 111207, 96: '{"cur_rate":[60,90],"support_etc2":false}', 97: 1, 98: 1, 99: "4", 100: "4",
        102: "B\\FFP[[\tf", 103: 1, 104: 28754, 105: 1,
        106: "https://dl.ak.freefiremobile.com/live/ABHotUpdates/|https://core-ak.freefiremobile.com/live/ABHotUpdates/|a4332cb1c1a84e51dd77441e4856ed5a",
        107: "1.477aa00e98bf924c"
    }
    return bytes.fromhex(encrypt_aes(create_proto(fields).hex()))

async def MajorLogin(payload):
    base = login_url.rstrip("/")
    if not base.startswith(("http://", "https://")): base = "https://" + base
    url = f"{base}/MajorLogin"
    Hr["X-GA-SV"] = str(int(time.time()))
    Hr["ReleaseVersion"] = ob
    ssl_context = ssl.create_default_context()
    ssl_context.check_hostname = False; ssl_context.verify_mode = ssl.CERT_NONE
    async with aiohttp.ClientSession() as session:
        async with session.post(url, data=payload, headers=Hr, ssl=ssl_context) as r:
            if r.status != 200: return None
            raw = await r.read()
            return raw[64:] if len(raw) > 64 else raw

async def GetLoginData(base_url, payload, token):
    url = f"{base_url}/GetLoginData"
    ssl_context = ssl.create_default_context()
    ssl_context.check_hostname = False; ssl_context.verify_mode = ssl.CERT_NONE
    Hr['Authorization'] = f"Bearer {token}"
    async with aiohttp.ClientSession() as session:
        async with session.post(url, data=payload, headers=Hr, ssl=ssl_context) as r:
            if r.status == 200: return await r.read()
            return None

async def DecRypTMajoRLoGin(MajoRLoGinResPonsE):
    class P:
        def __init__(self, f):
            self.account_uid = int(f.get(1, 0)); self.region = str(f.get(2, ""))
            self.token = str(f.get(8, "")); self.url = str(f.get(10, ""))
            self.timestamp = int(f.get(21, 0))
            rk = f.get(22, b"")
            self.key = bytes.fromhex(rk.replace(" ", "")) if isinstance(rk, str) else bytes(rk)
            riv = f.get(23, b"")
            self.iv = bytes.fromhex(riv.replace(" ", "")) if isinstance(riv, str) else bytes(riv)
    def dv(buf, off):
        res, sh = 0, 0
        while True:
            if off >= len(buf): raise IndexError
            b = buf[off]; off += 1
            res += (b & 0x7F) << sh; sh += 7
            if b < 0x80: break
        return res, off
    def dp(buf):
        off, parts, blen = 0, [], len(buf)
        try:
            while off < blen:
                it, off = dv(buf, off)
                wt, fn = it & 7, it >> 3
                if wt == 0: val, off = dv(buf, off)
                elif wt == 2:
                    length, off = dv(buf, off)
                    if off + length > blen: return None
                    val = buf[off:off+length]; off += length
                elif wt == 5:
                    if off + 4 > blen: return None
                    val = struct.unpack_from("<I", buf, off)[0]; off += 4
                elif wt == 1:
                    if off + 8 > blen: return None
                    val = struct.unpack_from("<Q", buf, off)[0]; off += 8
                else: return None
                parts.append((fn, wt, val))
            return parts
        except: return None
    def td(parts):
        r = {}
        for fn, wt, v in parts:
            if wt == 2:
                try: val = v.decode("utf-8")
                except: val = v
            else: val = v
            r[fn] = val
        return r
    buf = MajoRLoGinResPonsE
    try:
        c = AES.new(b'Yg&tc%DEuh6%Zc^8', AES.MODE_CBC, b'6oyZDr22E3ychjM%')
        buf = unpad(c.decrypt(buf), AES.block_size)
    except: pass
    p = dp(buf)
    if p:
        d = td(p)
        if 1 in d or 8 in d or 10 in d: return P(d)
    for o in range(len(buf)):
        p = dp(buf[o:])
        if p:
            d = td(p)
            if 1 in d or 8 in d or 10 in d: return P(d)
    return P({})

# ================================================================
# ROOM BOT — Direct Join Spam Mode
# ================================================================
class RoomBot:
    def __init__(self, uid, password, index=0):
        self.uid, self.password, self.index = uid, password, index
        self.is_running = True
        self.key = self.iv = self.region = None
        self.bot_uid = None
        self.Nm = "Unknown"
        self.jwt_token = None
        self.chat_auth = None
        self.online_auth = None
        self.chat_ip = self.chat_port = None
        self.online_ip = self.online_port = None
        self.online_writer = None
        self.online_reader = None
        self._ready_event = None
        self._current_state = "init"
        update_bot_info(self.uid, status="🔄 Initializing...")

    async def _do_login(self):
        oi, at = await GeNeRaTeAccAccess(self.uid, self.password)
        if not oi: return False
        payload = await EncRypTMajoRLoGin(oi, at, FREEFIRE_VERSION_NAME)
        resp = await MajorLogin(payload)
        if not resp: return False
        try: auth = await DecRypTMajoRLoGin(resp)
        except: return False
        if not getattr(auth, 'token', None) or not getattr(auth, 'url', None): return False

        ld = await GetLoginData(auth.url, payload, auth.token)
        if not ld: return False

        self.key, self.iv = auth.key, auth.iv
        self.region, self.bot_uid = auth.region, auth.account_uid
        self.jwt_token = auth.token

        en = extract_player_name(ld)
        if en and len(en) < 60: self.Nm = en
        else:
            try:
                dj = jwt.decode(auth.token, options={"verify_signature": False})
                fb = dj.get('nickname')
                self.Nm = str(fb) if fb and len(str(fb)) < 30 else f"Player_{str(auth.account_uid)[-4:]}"
            except: self.Nm = f"Player_{str(auth.account_uid)[-4:]}"

        try:
            from Pb2 import PorTs_pb2
            pd = PorTs_pb2.GetLoginData(); pd.ParseFromString(ld)
            oip, opp = pd.Online_IP_Port.split(":")
            cip, cpp = pd.AccountIP_Port.split(":")
            self.online_ip, self.online_port = oip, int(opp)
            self.chat_ip, self.chat_port = cip, int(cpp)
        except Exception as e:
            return False

        self.chat_auth = create_auth_token_chat(auth.account_uid, auth.token, auth.timestamp, auth.key, auth.iv)
        self.online_auth = create_auth_token_online(auth.account_uid, auth.token, auth.timestamp, auth.key, auth.iv)
        if not self.chat_auth or not self.online_auth: return False

        update_bot_info(self.uid, status="✅ Logged In", account_uid=str(auth.account_uid))
        return True

    async def keep_online_forever(self):
        global online_count
        while self.is_running:
            if is_offline():
                update_bot_info(self.uid, status="🔴 Offline")
                await asyncio.sleep(1); continue

            try:
                if not await self._do_login():
                    update_bot_info(self.uid, status="❌ Login Failed")
                    await asyncio.sleep(3); continue

                with active_lock:
                    if not any(a['uid'] == self.uid for a in active_accounts):
                        online_count += 1
                        active_accounts.append({
                            'uid': self.uid, 'bot_uid': str(self.bot_uid),
                            'name': self.Nm, 'region': self.region or 'BD',
                            'time': datetime.now().strftime('%H:%M:%S'),
                            'room_id': '—', 'room_state': 'Online',
                            'players': '—', 'cycle': 0
                        })

                self._current_state = "online"
                update_bot_info(self.uid, status="🟢 Online")

                self._ready_event = asyncio.Event()
                t_online = asyncio.create_task(self.tcp_online_loop())
                try:
                    await t_online
                finally:
                    if not t_online.done(): t_online.cancel()

            except Exception as e:
                update_bot_info(self.uid, status="❌ Error")

            remove_active_account(self.uid)
            self._current_state = "init"

            if is_offline(): continue
            await asyncio.sleep(2)

    async def tcp_online_loop(self):
        while self.is_running:
            if is_offline():
                update_bot_info(self.uid, status="🔴 Offline")
                await asyncio.sleep(1)
                continue
            try:
                reader, writer = await asyncio.open_connection(self.online_ip, self.online_port)
                writer.write(bytes.fromhex(self.online_auth)); await writer.drain()
                self.online_reader, self.online_writer = reader, writer
                update_bot_info(self.uid, status="🟢 Online")

                try:
                    await asyncio.wait_for(reader.read(4096), timeout=1.0)
                except Exception:
                    pass

                await self._main_loop(writer, reader)

            except Exception as e:
                pass

            try:
                if self.online_writer and not self.online_writer.is_closing():
                    self.online_writer.close()
                    try: await self.online_writer.wait_closed()
                    except: pass
            except: pass
            self.online_writer = None; self.online_reader = None
            if is_offline(): continue
            await asyncio.sleep(1.5)

    async def _drain_reader(self, reader, timeout=0.2):
        try:
            while True:
                chunk = await asyncio.wait_for(reader.read(8192), timeout=timeout)
                if not chunk: break
        except (asyncio.TimeoutError, Exception):
            pass

    async def _main_loop(self, writer, reader):
        while self.is_running:
            if is_offline():
                break

            with custom_lock:
                target_room = custom_state.get("target_room_id")
                room_pwd = custom_state.get("password", "")
                spamming = custom_state.get("spamming", False)

            if not spamming or is_stopped():
                if self._current_state == "in_room":
                    await self._leave_room(writer, reader)
                    self._current_state = "online"
                    update_bot_info(self.uid, status="🟢 Online")
                    update_active_account(self.uid, room_id="—", room_state="Online", players="—")
                await asyncio.sleep(0.1)
                continue

            if target_room:
                if self._current_state != "in_room":
                    ok = await self._join_custom_room(writer, reader, target_room, room_pwd)
                    if ok:
                        self._current_state = "in_room"
                        with custom_lock:
                            custom_state["bots_in_room"].add(self.uid)
                    else:
                        with web_config_lock:
                            rd = web_config.get("join_retry_delay_sec", 0.1)
                        await asyncio.sleep(rd)
                else:
                    await self._send_welcome(writer, target_room)
                    with web_config_lock:
                        sd = web_config.get("spam_delay_sec", 0.05)
                    await asyncio.sleep(sd)
            else:
                await asyncio.sleep(0.1)

    async def _join_custom_room(self, writer, reader, room_id, password):
        try:
            if writer.is_closing(): return False
            
            # পাসওয়ার্ড থাকলে পাসওয়ার্ড দিয়ে জয়েন, না থাকলে সরাসরি জয়েন
            if password:
                pkt = await self._join_with_password(room_id, password)
            else:
                pkt = await Mahir_Room_packet_type3(room_id, self.key, self.iv)
                
            if not pkt: return False
            
            writer.write(pkt); await writer.drain()
            with stats_lock: 
                global total_joined
                total_joined += 1
            update_bot_info(self.uid, status=f"✅ Joined {room_id}")
            update_active_account(self.uid, room_id=str(room_id), room_state="JOINED", players="—")
            await asyncio.sleep(0.1)
            return True
        except Exception as e:
            return False

    async def _join_with_password(self, room_id, password):
        try:
            from xC4 import CrEaTe_ProTo, GeneRaTePk
            fields = {
                1: 3,
                2: {
                    1: int(room_id),
                    8: {1: 'IDC4', 2: 361, 3: 'ME'},
                    9: bytes.fromhex("01090a0b1219202729"),
                    10: 1,
                    12: bytes.fromhex("ffffffffffffffffff01ffffffffffffffffff01"),
                    13: 2,
                    14: 1,
                    16: 'en',
                    17: str(password),
                    22: {1: 21},
                    24: 1,
                },
            }
            proto_bytes = await CrEaTe_ProTo(fields)
            return await GeneRaTePk(proto_bytes.hex(), '0E15', self.key, self.iv)
        except Exception as e:
            return None

    async def _send_welcome(self, writer, room_id):
        try:
            if writer.is_closing(): return
            global total_msgs_sent
            msg = f"🔥 AGSxSPAM 🔥 | Room: {room_id}"
            chat_pkt = await Mahir_Channel_packet(
                room_id=room_id, message=msg, bot_uid=self.bot_uid,
                bot_name=self.Nm, key=self.key, iv=self.iv
            )
            if chat_pkt:
                writer.write(chat_pkt); await writer.drain()
                with stats_lock: total_msgs_sent += 1
        except Exception: pass

    async def _leave_room(self, writer, reader):
        try:
            if writer.is_closing(): return
            exit_pkt = await exit_packet(self.bot_uid, self.key, self.iv, exit_type=6)
            if exit_pkt:
                writer.write(exit_pkt)
                try:
                    await writer.drain()
                except: pass
            await self._drain_reader(reader, timeout=0.1)
            with custom_lock:
                custom_state["bots_in_room"].discard(self.uid)
        except Exception: pass

# ================================================================
# BATCH LOADER
# ================================================================
async def batch_account_loader():
    global total_accounts
    active_bots, bot_tasks, last_passwords = {}, {}, {}
    console.print("[bold cyan]🚀 AGSxSPAM Batch Loader started...[/bold cyan]")

    while True:
        try:
            accounts = load_accounts()
            total_accounts = len(accounts)

            if is_offline():
                for k in list(bot_tasks.keys()):
                    try:
                        if k in active_bots: active_bots[k].is_running = False
                        if not bot_tasks[k].done(): bot_tasks[k].cancel()
                    except: pass
                    remove_active_account(k)
                    with running_bots_lock: running_bots.pop(k, None)
                bot_tasks.clear(); active_bots.clear()
                await asyncio.sleep(0.5); continue

            if is_online_all():
                for uid, pwd in accounts.items():
                    if uid in last_passwords and last_passwords[uid] != pwd:
                        if uid in active_bots:
                            try: active_bots[uid].is_running = False
                            except: pass
                            del active_bots[uid]
                        if uid in bot_tasks:
                            if not bot_tasks[uid].done(): bot_tasks[uid].cancel()
                            del bot_tasks[uid]
                    last_passwords[uid] = pwd

                    if uid in bot_tasks and not bot_tasks[uid].done(): continue
                    if uid in bot_tasks: del bot_tasks[uid]
                    bot = RoomBot(uid=uid, password=pwd, index=len(bot_tasks) + 1)
                    active_bots[uid] = bot
                    with running_bots_lock: running_bots[uid] = bot
                    bot_tasks[uid] = asyncio.create_task(bot.keep_online_forever())
                    await asyncio.sleep(0.05)

        except Exception as e:
            console.print(f"[red]Loader: {e}[/red]")
        await asyncio.sleep(1)

# ================================================================
# WEB SERVER
# ================================================================
class BotHandler(BaseHTTPRequestHandler):
    def _json_response(self, data, status=200):
        self.send_response(status)
        self.send_header('Content-type', 'application/json; charset=utf-8')
        self.end_headers()
        self.wfile.write(json.dumps(data, ensure_ascii=False, default=str).encode('utf-8'))

    def _text_response(self, data, status=200):
        self.send_response(status)
        self.send_header('Content-type', 'text/plain; charset=utf-8')
        self.end_headers()
        self.wfile.write(data if isinstance(data, bytes) else data.encode('utf-8'))

    def _read_body(self):
        try:
            cl = int(self.headers.get('Content-Length', 0))
            return self.rfile.read(cl).decode('utf-8')
        except: return ""

    def _esc(self, s):
        return str(s).replace('&', '&amp;').replace('<', '&lt;').replace('>', '&gt;')

    def _check_auth(self):
        return True

    def do_GET(self):
        parsed = urlparse(self.path)
        path = parsed.path

        if path == '/':
            if not self._check_auth():
                self.send_response(200)
                self.send_header('Content-type', 'text/html; charset=utf-8')
                self.end_headers()
                self.wfile.write(self._login_html().encode('utf-8')); return
            self.send_response(200)
            self.send_header('Content-type', 'text/html; charset=utf-8')
            self.end_headers()
            self.wfile.write(self._dashboard_html().encode('utf-8')); return

        if path == '/api/stats':
            with active_lock:
                accs = list(active_accounts); oc = online_count
            try: total = len(load_accounts())
            except: total = 0
            with stats_lock:
                st_joined, st_msgs = total_joined, total_msgs_sent
            with custom_lock:
                cs = {
                    "room_id": custom_state["target_room_id"],
                    "spamming": custom_state["spamming"],
                    "bots_in_room": len(custom_state["bots_in_room"]),
                }
            self._json_response({
                'online': oc, 'total': total, 'threads': len(accs),
                'joined': st_joined, 'msgs': st_msgs,
                'custom': cs,
                'accounts': accs,
                'offline_all': is_offline(),
                'stopped': is_stopped(),
            }); return

        if path == '/api/logs':
            with log_lock: logs = list(log_buffer)
            self._json_response({'logs': logs}); return

        if path == '/api/accounts':
            try:
                with open(ACCOUNTS_FILE, "r", encoding="utf-8") as f: content = f.read()
            except: content = ""
            accs = load_accounts()
            self._json_response({'content': content, 'count': len(accs)}); return

        self.send_response(404); self.end_headers()

    def do_POST(self):
        raw = self._read_body()

        if self.path == '/login':
            params = parse_qs(raw)
            pw = params.get('password', [''])[0]
            if pw == WEBSITE_PASSWORD:
                self.send_response(200)
                self.send_header('Set-Cookie', 'ags_auth=yes; Path=/; Max-Age=86400')
                self.send_header('Content-type', 'text/plain')
                self.end_headers()
                self.wfile.write(b'OK'); return
            self._text_response('WRONG', 401); return

        if not self._check_auth():
            self._text_response('AUTH', 401); return

        if self.path == '/online_all':
            set_offline_all(False); set_stop_all(False); set_online_all(True); set_stop_spam(True)
            self._text_response('OK'); return

        if self.path == '/offline_all':
            set_offline_all(True); set_online_all(False); set_stop_all(True)
            with custom_lock:
                custom_state["spamming"] = False
                custom_state["target_room_id"] = None
                custom_state["bots_in_room"].clear()
            self._text_response('OK'); return

        if self.path == '/start_spam':
            params = parse_qs(raw)
            room_id = params.get('room_id', [''])[0].strip()
            password = params.get('password', [''])[0].strip()
            if not room_id:
                self._text_response('No room', 400); return
            with custom_lock:
                custom_state["target_room_id"] = room_id
                custom_state["password"] = password
                custom_state["spamming"] = True
                custom_state["bots_in_room"].clear()
            set_stop_all(False); set_stop_spam(False); set_offline_all(False); set_online_all(True)
            self._text_response('OK'); return

        if self.path == '/stop_all':
            set_stop_all(True); set_stop_spam(True)
            with custom_lock:
                custom_state["spamming"] = False
                custom_state["target_room_id"] = None
                custom_state["bots_in_room"].clear()
            self._text_response('OK'); return

        if self.path == '/save_accounts':
            params = parse_qs(raw)
            new_content = params.get('content', [''])[0]
            try:
                with open(ACCOUNTS_FILE, "w", encoding="utf-8") as f:
                    f.write(new_content)
                self._text_response('OK'); return
            except Exception as e:
                self._text_response(f'Error: {e}', 500); return

        if self.path == '/add_account':
            params = parse_qs(raw)
            uid = params.get('uid', [''])[0].strip()
            pwd = params.get('password', [''])[0].strip()
            if not uid.isdigit() or not pwd:
                self._text_response('Invalid', 400); return
            try:
                accs = load_accounts(); accs[uid] = pwd; save_accounts(accs)
                self._text_response('OK'); return
            except Exception as e:
                self._text_response(f'Error: {e}', 500); return

        self.send_response(404); self.end_headers()

    def log_message(self, format, *args): pass

    def _login_html(self):
        return """<!DOCTYPE html>
<html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>AGSxSPAM · Login</title>
<link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@700;900&family=Rajdhani:wght@500;700&display=swap" rel="stylesheet">
<style>
*{margin:0;padding:0;box-sizing:border-box}
body{font-family:'Rajdhani',sans-serif;min-height:100vh;display:grid;place-items:center;background:#05070F;color:#F8FAFC;overflow:hidden}
body::before{content:'';position:fixed;inset:0;background:radial-gradient(900px 700px at 0% 0%,rgba(34,211,238,.15),transparent 55%),radial-gradient(900px 700px at 100% 100%,rgba(168,85,247,.15),transparent 55%);pointer-events:none}
.box{position:relative;z-index:1;width:min(420px,90vw);background:linear-gradient(135deg,rgba(15,22,40,.95),rgba(19,27,51,.85));border:1px solid #1E2A44;border-radius:20px;padding:40px 30px;box-shadow:0 25px 80px rgba(0,0,0,.7)}
h1{font-family:'Orbitron';font-size:2.2em;font-weight:900;letter-spacing:4px;text-align:center;background:linear-gradient(135deg,#fff,#22D3EE);-webkit-background-clip:text;-webkit-text-fill-color:transparent;margin-bottom:8px}
.sub{text-align:center;color:#94A3B8;font-size:.85em;letter-spacing:3px;text-transform:uppercase;margin-bottom:30px}
.field{margin-bottom:20px}
label{display:block;font-size:.72em;font-weight:700;letter-spacing:2px;text-transform:uppercase;color:#94A3B8;margin-bottom:8px}
input{width:100%;padding:14px 16px;background:rgba(5,7,15,.9);border:1px solid #1E2A44;border-radius:12px;font-family:'JetBrains Mono',monospace;color:#22D3EE;font-size:1em;outline:none;transition:.2s}
input:focus{border-color:#22D3EE;box-shadow:0 0 0 3px rgba(34,211,238,.15)}
button{width:100%;padding:15px;border:0;border-radius:12px;font-family:'Rajdhani';font-size:1em;font-weight:700;letter-spacing:2px;text-transform:uppercase;color:#fff;background:linear-gradient(135deg,#22D3EE,#0891B2);cursor:pointer;transition:.2s}
button:hover{transform:translateY(-2px);box-shadow:0 12px 30px rgba(34,211,238,.4)}
.err{color:#EF4444;text-align:center;font-size:.85em;margin-top:14px;font-weight:700;letter-spacing:1px;display:none}
.dev{text-align:center;margin-top:26px;font-size:.75em;color:#64748B;letter-spacing:1.5px}
.dev b{color:#A855F7}
</style></head><body>
<form class="box" onsubmit="event.preventDefault();doLogin()">
  <h1>AGSxSPAM</h1>
  <div class="sub">Custom Room Bot</div>
  <div class="field"><label>🔐 Access Password</label><input id="pw" type="password" placeholder="Enter password" autofocus></div>
  <button type="submit">🚀 Login</button>
  <div class="err" id="err">❌ Wrong password</div>
  <div class="dev">Dev: <b>ags_atif</b></div>
</form>
<script>
async function doLogin(){
  const pw=document.getElementById('pw').value;
  if(!pw){document.getElementById('err').style.display='block';return}
  const r=await fetch('/login',{method:'POST',body:'password='+encodeURIComponent(pw),headers:{'Content-Type':'application/x-www-form-urlencoded'}});
  if(r.ok)location.reload();
  else document.getElementById('err').style.display='block';
}
</script></body></html>"""

    def _dashboard_html(self):
        with active_lock:
            cur_online, cur_total, cur_threads = online_count, total_accounts, len(active_accounts)
        with stats_lock:
            st_joined, st_msgs = total_joined, total_msgs_sent
        with custom_lock:
            cs = dict(custom_state)
            cs["bots_in_room"] = len(custom_state["bots_in_room"])

        # স্ট্যাটাস HTML
        if cs["spamming"]:
            custom_status_html = f"""
            <div class="custom-status found">
              <div style="font-size:2em">🔥</div>
              <div>
                <div class="cs-title">Spamming Active!</div>
                <div class="cs-sub">Room: <b style="color:#22D3EE;font-family:monospace">{cs['target_room_id'] or 'N/A'}</b> · Bots inside: {cs["bots_in_room"]}</div>
              </div>
            </div>
            <button class="btn red" style="width:100%;margin-top:10px" onclick="stopAll()">🛑 STOP SPAM</button>
            """
        else:
            custom_status_html = """
            <div class="custom-status">
              <div style="font-size:2em">💤</div>
              <div><div class="cs-title">Ready to Spam</div><div class="cs-sub">Enter Custom UID and Password to begin</div></div>
            </div>
            """

        return f"""<!DOCTYPE html>
<html lang="en"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>AGSxSPAM · Dashboard</title>
<link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@700;900&family=Rajdhani:wght@500;700&family=JetBrains+Mono&display=swap" rel="stylesheet">
<style>
:root{{--bg:#05070F;--panel:#0F1628;--line:#1E2A44;--cyan:#22D3EE;--violet:#A855F7;--magenta:#EC4899;--green:#10B981;--amber:#F59E0B;--red:#EF4444;--txt:#F8FAFC;--txt2:#94A3B8;--txt3:#64748B}}
*{{margin:0;padding:0;box-sizing:border-box}}
body{{font-family:'Rajdhani',sans-serif;background:var(--bg);color:var(--txt);min-height:100vh;padding:20px}}
body::before{{content:'';position:fixed;inset:0;pointer-events:none;background:radial-gradient(900px 700px at 0% 0%,rgba(34,211,238,.10),transparent 55%),radial-gradient(900px 700px at 100% 100%,rgba(168,85,247,.10),transparent 55%)}}
.wrap{{max-width:1250px;margin:0 auto;position:relative;z-index:1}}
.topbar{{display:flex;justify-content:space-between;align-items:center;gap:14px;padding:18px 22px;background:linear-gradient(135deg,rgba(15,22,40,.92),rgba(19,27,51,.75));border:1px solid var(--line);border-radius:16px;margin-bottom:18px;flex-wrap:wrap}}
.title{{font-family:'Orbitron',sans-serif;font-size:1.3em;font-weight:900;letter-spacing:3px;background:linear-gradient(135deg,#fff,var(--cyan));-webkit-background-clip:text;-webkit-text-fill-color:transparent}}
.pill{{display:inline-flex;align-items:center;gap:6px;padding:6px 13px;border-radius:999px;font-size:.7em;font-weight:700;letter-spacing:1.3px;text-transform:uppercase;border:1px solid rgba(34,211,238,.35);background:rgba(34,211,238,.06);color:var(--cyan)}}
.pill.green{{background:rgba(16,185,129,.08);color:var(--green);border-color:rgba(16,185,129,.35)}}
.pill.violet{{background:rgba(168,85,247,.08);color:var(--violet);border-color:rgba(168,85,247,.35)}}
.pill.red{{background:rgba(239,68,68,.08);color:var(--red);border-color:rgba(239,68,68,.35)}}
.dot{{width:7px;height:7px;border-radius:50%;background:currentColor;box-shadow:0 0 8px currentColor;animation:blink 1.4s infinite}}
@keyframes blink{{50%{{opacity:.4;transform:scale(.85)}}}}
.stats{{display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:12px;margin-bottom:18px}}
.stat{{background:var(--panel);border:1px solid var(--line);border-radius:16px;padding:20px;display:flex;gap:14px;align-items:center}}
.stat-ico{{width:50px;height:50px;border-radius:13px;display:grid;place-items:center;font-size:1.5em;background:rgba(255,255,255,.04);border:1px solid rgba(56,189,248,.35)}}
.stat-val{{font-family:'Orbitron',sans-serif;font-size:1.7em;font-weight:900;line-height:1;color:var(--cyan);text-shadow:0 0 20px var(--cyan)}}
.stat-lbl{{font-size:.66em;font-weight:700;letter-spacing:2px;text-transform:uppercase;color:var(--txt2)}}
.panel{{background:var(--panel);border:1px solid var(--line);border-radius:16px;padding:22px;margin-bottom:18px}}
.panel-h{{display:flex;justify-content:space-between;align-items:center;padding-bottom:14px;margin-bottom:18px;border-bottom:1px solid var(--line);flex-wrap:wrap;gap:10px}}
.panel-t{{display:flex;align-items:center;gap:12px;font-family:'Orbitron',sans-serif;font-size:.95em;font-weight:700;letter-spacing:2px;text-transform:uppercase}}
.panel-i{{width:36px;height:36px;border-radius:10px;display:grid;place-items:center;background:linear-gradient(135deg,rgba(34,211,238,.18),rgba(168,85,247,.14));border:1px solid rgba(56,189,248,.35)}}
.btn{{display:inline-flex;align-items:center;justify-content:center;gap:8px;padding:13px 24px;border:0;border-radius:11px;font-family:'Rajdhani',sans-serif;font-size:.95em;font-weight:700;letter-spacing:1.4px;text-transform:uppercase;color:#fff;cursor:pointer;transition:all .2s;background:linear-gradient(135deg,var(--cyan),#0891B2)}}
.btn:hover{{transform:translateY(-2px);box-shadow:0 12px 30px rgba(0,0,0,.4)}}
.btn.green{{background:linear-gradient(135deg,var(--green),#047857)}}
.btn.red{{background:linear-gradient(135deg,var(--red),#B91C1C)}}
.btn.amber{{background:linear-gradient(135deg,var(--amber),#D97706)}}
.btn.violet{{background:linear-gradient(135deg,var(--violet),#7C3AED)}}
.btn:disabled{{opacity:.5;cursor:not-allowed;transform:none!important}}
.field{{display:flex;flex-direction:column;gap:8px;margin-bottom:14px}}
.field-lbl{{font-size:.7em;font-weight:700;letter-spacing:2px;text-transform:uppercase;color:var(--txt2)}}
input,textarea{{width:100%;padding:12px 14px;background:rgba(5,7,15,.8);border:1px solid var(--line);border-radius:11px;font-family:'JetBrains Mono',monospace;font-size:.9em;color:var(--cyan);outline:none}}
input:focus,textarea:focus{{border-color:var(--cyan);box-shadow:0 0 0 3px rgba(34,211,238,.12)}}
.grid-2{{display:grid;grid-template-columns:1fr 1fr;gap:12px}}
table{{width:100%;border-collapse:collapse}}
th,td{{padding:11px 13px;border-bottom:1px solid var(--line);font-size:.85em;text-align:left;white-space:nowrap}}
th{{background:rgba(19,27,51,.9);color:var(--cyan);font-family:'Orbitron',sans-serif;font-size:.66em;letter-spacing:1.6px;text-transform:uppercase;position:sticky;top:0}}
.tbl-wrap{{overflow:auto;max-height:400px;border-radius:11px;border:1px solid var(--line);background:rgba(5,7,15,.55)}}
.log-box{{height:320px;overflow-y:auto;padding:16px;border-radius:11px;border:1px solid var(--line);background:#02040A;font-family:'JetBrains Mono',monospace;font-size:12px;line-height:1.8;color:#4ADE80}}
.log-box>div{{padding:3px 10px;border-left:2px solid transparent}}
.log-box>div:hover{{background:rgba(34,211,238,.06);border-left-color:var(--cyan)}}
.toast{{visibility:hidden;position:fixed;right:20px;bottom:20px;padding:15px 20px;border-radius:11px;color:#fff;font-weight:700;background:linear-gradient(135deg,var(--green),#059669);box-shadow:0 14px 42px rgba(0,0,0,.6);opacity:0;transform:translateY(20px);transition:all .35s;z-index:999}}
.toast.show{{visibility:visible;opacity:1;transform:translateY(0)}}
.action-grid{{display:grid;grid-template-columns:1fr 1fr;gap:14px}}
.action-grid .btn{{padding:22px 20px;font-size:1.05em;flex-direction:column;gap:6px;line-height:1.2}}
.action-grid .btn small{{font-size:.7em;opacity:.85;letter-spacing:1px;text-transform:none}}
.custom-status{{display:flex;align-items:center;gap:16px;padding:20px;border-radius:13px;background:rgba(5,7,15,.6);border:1px solid var(--line);margin-bottom:14px}}
.custom-status.found{{background:rgba(16,185,129,.1);border-color:rgba(16,185,129,.5)}}
.cs-title{{font-family:'Orbitron';font-size:1em;font-weight:700;letter-spacing:1.5px;margin-bottom:4px}}
.cs-sub{{font-size:.85em;color:var(--txt2)}}
.spin{{width:36px;height:36px;border:3px solid rgba(34,211,238,.2);border-top-color:var(--cyan);border-radius:50%;animation:spin 1s linear infinite}}
@keyframes spin{{to{{transform:rotate(360deg)}}}}
.badge{{display:inline-block;padding:3px 9px;border-radius:6px;font-size:.7em;font-weight:700;letter-spacing:1px;text-transform:uppercase}}
.badge.on{{background:rgba(16,185,129,.15);color:var(--green)}}
.badge.off{{background:rgba(239,68,68,.15);color:var(--red)}}
.badge.room{{background:rgba(168,85,247,.15);color:var(--violet)}}
</style></head><body>
<div class="wrap">
  <div class="topbar">
    <div class="title">AGSxSPAM · DIRECT JOIN</div>
    <div style="display:flex;gap:8px;flex-wrap:wrap">
      <span class="pill green"><span class="dot"></span> System Online</span>
      <span class="pill violet">📦 {FREEFIRE_VERSION_NAME}</span>
      <span class="pill">{CURRENT_OB}</span>
      <span class="pill amber">👨‍💻 ags_atif</span>
    </div>
  </div>

  <div class="stats">
    <div class="stat"><div class="stat-ico">🟢</div><div><div class="stat-val" id="s-on">{cur_online}</div><div class="stat-lbl">Online Bots</div></div></div>
    <div class="stat"><div class="stat-ico">📊</div><div><div class="stat-val" id="s-tot">{cur_total}</div><div class="stat-lbl">Total Accounts</div></div></div>
    <div class="stat"><div class="stat-ico">🚪</div><div><div class="stat-val" id="s-joined">{st_joined}</div><div class="stat-lbl">Total Joins</div></div></div>
    <div class="stat"><div class="stat-ico">💬</div><div><div class="stat-val" id="s-msgs">{st_msgs}</div><div class="stat-lbl">Msgs Sent</div></div></div>
    <div class="stat"><div class="stat-ico">🏠</div><div><div class="stat-val" id="s-inroom">{cs["bots_in_room"]}</div><div class="stat-lbl">In Room</div></div></div>
  </div>

  <div class="panel">
    <div class="panel-h"><div class="panel-t"><div class="panel-i">⚡</div> Master Controls</div></div>
    <div class="action-grid">
      <button class="btn green" onclick="onlineAll()">🟢 ONLINE ALL<small>Login all & keep online</small></button>
      <button class="btn red" onclick="offlineAll()">🔴 OFFLINE ALL<small>Stop & disconnect all</small></button>
    </div>
  </div>

  <!-- Direct Custom Room Input -->
  <div class="panel">
    <div class="panel-h"><div class="panel-t"><div class="panel-i">🚀</div> Direct Custom Room Spam</div></div>
    <div class="grid-2">
      <div class="field"><label class="field-lbl">Custom Room UID (9 digits)</label><input id="target-uid" placeholder="e.g. 233194755" maxlength="12"></div>
      <div class="field"><label class="field-lbl">Password (Optional)</label><input id="target-pwd" placeholder="Leave empty if no password" type="password"></div>
    </div>
    <button class="btn green" style="width:100%;padding:18px;font-size:1.1em;margin-top:10px" onclick="startSpam()">🚀 START JOIN (SPAM)</button>
  </div>

  <div class="panel">
    <div class="panel-h"><div class="panel-t"><div class="panel-i">🎯</div> Spam Status</div></div>
    {custom_status_html}
  </div>

  <div class="panel">
    <div class="panel-h"><div class="panel-t"><div class="panel-i">🛑</div> Emergency Stop</div></div>
    <button class="btn red" style="width:100%;padding:20px;font-size:1.1em" onclick="stopAll()">🛑 STOP ALL — Leave Room & Stay Online</button>
    <div style="text-align:center;margin-top:10px;font-size:.82em;color:#94A3B8">Bots will exit the room and remain online</div>
  </div>

  <div class="panel">
    <div class="panel-h"><div class="panel-t"><div class="panel-i">📋</div> Active Bots</div><span class="pill" id="active-count">0</span></div>
    <div class="tbl-wrap"><table>
      <thead><tr><th>Bot UID</th><th>Name</th><th>Region</th><th>Room</th><th>State</th><th>Time</th></tr></thead>
      <tbody id="bot-tbody"><tr><td colspan="6" style="text-align:center;padding:30px;color:#64748B">🔄 Loading...</td></tr></tbody>
    </table></div>
  </div>

  <div class="panel">
    <div class="panel-h"><div class="panel-t"><div class="panel-i">👥</div> Accounts</div><span class="pill" id="acc-count">0</span></div>
    <div class="grid-2">
      <div class="field"><label class="field-lbl">UID</label><input id="new-uid" placeholder="e.g. 1234567890"></div>
      <div class="field"><label class="field-lbl">Password</label><input id="new-pwd"></div>
    </div>
    <div style="display:flex;gap:10px;flex-wrap:wrap;margin-bottom:14px">
      <button class="btn green" onclick="addAcc()">➕ Add Account</button>
    </div>
    <div class="field"><label class="field-lbl">Edit All (uid:password)</label>
      <textarea id="acc-content" style="height:180px;color:#4ADE80;background:#02040A"></textarea></div>
    <button class="btn green" onclick="saveAcc()">💾 Save Accounts</button>
  </div>

  <div class="panel">
    <div class="panel-h"><div class="panel-t"><div class="panel-i">📜</div> Live Log</div></div>
    <div id="live-log" class="log-box">📡 Waiting...</div>
  </div>
</div>
<div class="toast" id="toast"></div>
<script>
function toast(m,c){{const t=document.getElementById('toast');t.innerText=m;t.style.background=`linear-gradient(135deg,${{c||'#10B981'}},${{c||'#10B981'}}cc)`;t.classList.add('show');clearTimeout(window._tt);window._tt=setTimeout(()=>t.classList.remove('show'),3000)}}
async function onlineAll(){{if(!confirm('Bring ALL accounts online?'))return;await fetch('/online_all',{{method:'POST'}});toast('🟢 All accounts going online...','#10B981')}}
async function offlineAll(){{if(!confirm('Take ALL accounts OFFLINE?'))return;await fetch('/offline_all',{{method:'POST'}});toast('🔴 All accounts going offline...','#EF4444')}}

async function startSpam(){{
    const uid=document.getElementById('target-uid').value.trim();
    const pwd=document.getElementById('target-pwd').value.trim();
    if(!uid||!/^\\d+$/.test(uid)){{toast('❌ Enter valid Room UID','#EF4444');return}}
    const b=new URLSearchParams();b.append('room_id',uid);b.append('password',pwd);
    const r=await fetch('/start_spam',{{method:'POST',body:b.toString()}});
    if(r.ok)toast('🚀 Spamming Started!','#10B981');else toast('❌ Failed','#EF4444')
}}

async function stopAll(){{if(!confirm('STOP ALL? Bots will leave room but stay online.'))return;await fetch('/stop_all',{{method:'POST'}});toast('🛑 Stopped. Bots leaving room...','#EF4444')}}
async function loadAcc(){{try{{const r=await fetch('/api/accounts');const d=await r.json();document.getElementById('acc-content').value=d.content||'';document.getElementById('acc-count').innerText=d.count+' Accounts'}}catch(e){{}}}}
async function addAcc(){{const uid=document.getElementById('new-uid').value.trim(),pwd=document.getElementById('new-pwd').value.trim();if(!uid||!pwd){{toast('❌ Empty','#EF4444');return}}const b=new URLSearchParams();b.append('uid',uid);b.append('password',pwd);try{{const r=await fetch('/add_account',{{method:'POST',body:b.toString()}});if(r.ok){{toast('✅ Added','#10B981');document.getElementById('new-uid').value='';document.getElementById('new-pwd').value='';loadAcc()}}else toast('❌ Failed','#EF4444')}}catch(e){{toast('❌','#EF4444')}}}}
async function saveAcc(){{const b=new URLSearchParams();b.append('content',document.getElementById('acc-content').value);try{{const r=await fetch('/save_accounts',{{method:'POST',body:b.toString()}});if(r.ok){{toast('💾 Saved','#10B981');loadAcc()}}else toast('❌','#EF4444')}}catch(e){{toast('❌','#EF4444')}}}}
async function fetchStats(){{
  try{{
    const r=await fetch('/api/stats');const d=await r.json();
    document.getElementById('s-on').innerText=d.online;
    document.getElementById('s-tot').innerText=d.total;
    document.getElementById('s-joined').innerText=d.joined;
    document.getElementById('s-msgs').innerText=d.msgs;
    document.getElementById('s-inroom').innerText=d.custom.bots_in_room||0;
    document.getElementById('active-count').innerText=(d.accounts||[]).length;
    const tb=document.getElementById('bot-tbody');
    if(d.accounts&&d.accounts.length){{
      tb.innerHTML=d.accounts.map(a=>`<tr><td style="font-family:monospace;color:#94A3B8">${{a.bot_uid}}</td><td style="color:#22D3EE;font-weight:700">${{a.name}}</td><td style="color:#F59E0B;font-weight:700">${{a.region}}</td><td style="color:#A855F7;font-family:monospace">${{a.room_id||'—'}}</td><td><span class="badge ${{a.room_state==='Online'?'on':'room'}}">${{a.room_state||'—'}}</span></td><td style="color:#64748B;font-family:monospace">${{a.time}}</td></tr>`).join('')
    }}else tb.innerHTML='<tr><td colspan="6" style="text-align:center;padding:30px;color:#64748B">⚠️ No active bots</td></tr>'
  }}catch(e){{}}
}}
async function fetchLogs(){{try{{const r=await fetch('/api/logs');const d=await r.json();const el=document.getElementById('live-log');const logs=d.logs||[];if(!logs.length)return;const atBottom=el.scrollTop+el.clientHeight>=el.scrollHeight-30;el.innerHTML=logs.map(l=>`<div>${{l.replace(/&/g,'&amp;').replace(/</g,'&lt;')}}</div>`).join('');if(atBottom)el.scrollTop=el.scrollHeight}}catch(e){{}}}}
loadAcc();setInterval(loadAcc,20000);fetchStats();setInterval(fetchStats,2000);fetchLogs();setInterval(fetchLogs,2500);
</script></body></html>"""

# ================================================================
# MAIN
# ================================================================
main_loop = None

def start_web_server():
    port = int(os.environ.get("PORT", 8080))
    try:
        server = HTTPServer(('0.0.0.0', port), BotHandler)
        console.print(f"[bold green]🌐 Dashboard: http://0.0.0.0:{port}[/bold green]")
        server.serve_forever()
    except OSError:
        console.print(f"[bold red]❌ Port {port} in use.[/bold red]")

async def main_async():
    global main_loop
    main_loop = asyncio.get_event_loop()
    print(render('AGSxSPAM', colors=['white', 'red'], align='center'))
    load_web_config()
    threading.Thread(target=start_web_server, daemon=True).start()
    await asyncio.sleep(1)
    asyncio.create_task(batch_account_loader())
    console.print(Panel(
        "[bold green]✅ AGSxSPAM DIRECT JOIN BOT Active[/bold green]\n"
        "[cyan]🌐 http://localhost:8080[/cyan]\n"
        "[yellow]🔐 Login password: AGSxSPAM[/yellow]\n"
        "[magenta]🟢 ONLINE ALL — সব অ্যাকাউন্ট অনলাইন[/magenta]\n"
        "[magenta]🔴 OFFLINE ALL — সব অ্যাকাউন্ট অফলাইন[/magenta]\n"
        "[magenta]🚀 START — UID এবং Password দিয়ে সরাসরি জয়েন[/magenta]\n"
        "[magenta]🛑 STOP ALL — রুম থেকে লিভ, কিন্তু অনলাইন[/magenta]\n"
        "[bold green]👨‍💻 Dev: ags_atif[/bold green]",
        title="[bold red]🔥 AGSxSPAM BOT 🔥[/bold red]",
        border_style="bright_red", expand=False))
    while True: await asyncio.sleep(3600)

def main():
    loop = asyncio.new_event_loop()
    asyncio.set_event_loop(loop)
    try: loop.run_until_complete(main_async())
    except KeyboardInterrupt: console.print("\n[bold red]Shutdown.[/bold red]")

if __name__ == "__main__":
    main()