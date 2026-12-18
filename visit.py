import json
import asyncio
import time
import sys
import os
import requests
import urllib3
import aiohttp
from Crypto.Cipher import AES

urllib3.disable_warnings(urllib3.exceptions.InsecureRequestWarning)

# ---------- Colors ----------
class C:
    R = '\033[91m'
    G = '\033[92m'
    Y = '\033[93m'
    B = '\033[94m'
    M = '\033[95m'
    CY = '\033[96m'
    W = '\033[97m'
    BOLD = '\033[1m'
    DIM = '\033[2m'
    RST = '\033[0m'

# ---------- Animation ----------
def type_text(text, delay=0.03, color=C.CY):
    for ch in text:
        sys.stdout.write(color + ch + C.RST)
        sys.stdout.flush()
        time.sleep(delay)
    print()

def loading_bar(text="Processing", duration=1.5, color=C.G):
    frames = ["|", "/", "-", "\\"]
    end = time.time() + duration
    i = 0
    while time.time() < end:
        sys.stdout.write(f"\r{color}{text} {frames[i % 4]}{C.RST}")
        sys.stdout.flush()
        i += 1
        time.sleep(0.1)
    sys.stdout.write(f"\r{color}{text} ✓{C.RST}\n")

def name_show():
    os.system('clear' if os.name != 'nt' else 'cls')
    print()
    banner = r"""
    "  ██╗░░██╗░█████╗░░██████╗░█████╗░███╗░░██╗  ",
    "  ██║░░██║██╔══██╗██╔════╝██╔══██╗████╗░██║  ",
    "  ███████║███████║╚█████╗░███████║██╔██╗██║  ",
    "  ██╔══██║██╔══██║░╚═══██╗██╔══██║██║╚████║  ",
    "  ██║░░██║██║░░██║██████╔╝██║░░██║██║░╚███║  ",
    "  ╚═╝░░╚═╝╚═╝░░╚═╝╚═════╝░╚═╝░░╚═╝╚═╝░░╚══╝  "
"""
    for line in banner.split("\n"):
        print(C.M + C.BOLD + line + C.RST)
        time.sleep(0.05)
    print()
    type_text("        ⚡ HP_MD_HASAN   VISIT BOT ⚡", 0.04, C.CY + C.BOLD)
    print()
    time.sleep(0.3)
    type_text("    » Free Fire Visit Bot «", 0.03, C.Y)
    print(C.DIM + "    ─────────────────────────" + C.RST)
    print()

# ---------- Protobuf helpers ----------
def vr(n):
    d = []
    while True:
        b = n & 0x7F
        n >>= 7
        if n:
            b |= 0x80
        d.append(b)
        if not n:
            break
    return bytes(d)

def pb(F):
    p = bytearray()
    for f, v in F.items():
        if isinstance(v, bool):
            p.extend(vr((f << 3) | 0)); p.extend(vr(1 if v else 0))
        elif isinstance(v, int):
            p.extend(vr((f << 3) | 0)); p.extend(vr(v))
        elif isinstance(v, str):
            d = v.encode(); p.extend(vr((f << 3) | 2)); p.extend(vr(len(d))); p.extend(d)
        elif isinstance(v, (bytes, bytearray)):
            d = bytes(v); p.extend(vr((f << 3) | 2)); p.extend(vr(len(d))); p.extend(d)
    return bytes(p)

def rv(data, pos):
    r = 0; s = 0
    while pos < len(data):
        b = data[pos]; pos += 1
        r |= (b & 0x7F) << s
        if not (b & 0x80):
            break
        s += 7
    return r, pos

def parse(data):
    f = {}; pos = 0; n = len(data)
    while pos < n:
        try:
            k, pos = rv(data, pos)
        except:
            break
        fn = k >> 3; wt = k & 7
        try:
            if wt == 0:
                v, pos = rv(data, pos)
            elif wt == 2:
                ln, pos = rv(data, pos); v = data[pos:pos + ln]; pos += ln
            elif wt == 5:
                v = data[pos:pos + 4]; pos += 4
            elif wt == 1:
                v = data[pos:pos + 8]; pos += 8
            else:
                break
        except:
            break
        f.setdefault(fn, []).append(v)
    return f

def enc(k, i, p):
    pl = 16 - (len(p) % 16)
    return AES.new(k, AES.MODE_CBC, i).encrypt(p + bytes([pl] * pl))

def strip_prefix(b):
    if len(b) <= 64:
        return b
    try:
        if 8 in parse(b):
            return b
    except:
        pass
    try:
        if 8 in parse(b[64:]):
            return b[64:]
    except:
        pass
    return b[64:]

# ---------- Auth ----------
def oauth(uid, pwd):
    H = {
        "User-Agent": "GarenaMSDK/4.0.19P4(G011A ;Android 9;en;US;)",
        "Content-Type": "application/json; charset=utf-8"
    }
    try:
        R = requests.post(
            "https://100067.connect.garena.com/api/v2/oauth/guest/token:grant",
            headers=H,
            json={
                "client_id": 100067,
                "client_secret": "2ee44819e9b4598845141067b281621874d0d5d7af9d8f7e00c1e54715b7d1e3",
                "client_type": 2,
                "device_id": "",
                "password": pwd,
                "response_type": "token",
                "uid": int(uid)
            },
            verify=False, timeout=20
        )
    except:
        return None
    if R.status_code not in (200, 201):
        return None
    try:
        J = R.json()
    except:
        return None
    if J.get("code") != 0:
        return None
    d = J.get("data", {})
    if not d.get("access_token") or not d.get("open_id"):
        return None
    return d

def get_jwt(uid, pwd):
    acc = oauth(uid, pwd)
    if not acc:
        return None
    P = {}
    P[3] = time.strftime("%Y-%m-%d %H:%M:%S"); P[4] = "free fire"; P[5] = 1; P[7] = "1.132.9"
    P[8] = "Android OS 14 / API-34 (UP1A.231005.007/V816.0.15.0.UNQMIXM)"
    P[9] = "Handheld"; P[10] = "Grameenphone"; P[11] = "CarrierDataNetwork"
    P[12] = 1666; P[13] = 750; P[14] = "352"; P[15] = "ARM64 FP ASIMD AES | 2400 | 8"
    P[16] = 5563; P[17] = "Mali-G57 MC2"
    P[18] = "OpenGL ES 3.2 v1.r32p1-01eac0.0a0b917d9265b4c01be9925306306139"
    P[19] = "Google|9cc73f7a-91f6-40f6-87ec-5b67e597eb8c"; P[20] = "59.152.5.188"
    P[21] = "en"; P[22] = acc["open_id"]; P[23] = "8"; P[24] = "Handheld"
    P[25] = "Xiaomi 2312DRAABI"; P[26] = "BD"; P[29] = acc["access_token"]; P[30] = 1
    P[41] = "Grameenphone"; P[42] = "Cellular"
    P[57] = "7428b253defc164018c604a1ebbfebdf"
    P[60] = 109685; P[61] = 58294; P[62] = 797; P[63] = 18000; P[64] = 58818; P[65] = 109685
    P[66] = 58818; P[67] = 109685; P[73] = 2
    P[74] = "/data/app/~~cqQgpdMykLQEM3odipXatw==/com.dts.freefireth-G6e5yOt1dtuXG5Ambhj18g==/lib/arm64"
    P[76] = 1
    P[77] = "b8e0cd5e295eee42f5860d3c86e483dd|/data/app/~~cqQgpdMykLQEM3odipXatw==/com.dts.freefireth-G6e5yOt1dtuXG5Ambhj18g==/base.apk"
    P[78] = 3; P[79] = 2; P[81] = "64"; P[83] = "2019121229"; P[85] = 3; P[86] = "OpenGLES2"
    P[87] = 4095; P[88] = 8
    P[89] = b"FwQVTgUPX1UaUllDDwcWCRBpWAUOUgsvA1snWlBaO1kFYg=="
    P[90] = "Dhaka"; P[91] = "C"; P[92] = 8043; P[93] = "android"
    P[94] = "KqsHT4XbSZhqerDNUhjbS3DxG/4+I62zQU2tZFJN91kBUICAlZ5yujshLKvjlk/KiShfKfis8EeB1PMhFHIodWPncZC4fCHYF3TcTwNj95aWY/S3"
    P[95] = 111207; P[96] = '{"cur_rate":[60,90,120],"support_etc2":false}'
    P[97] = 1; P[98] = 1; P[99] = "4"; P[100] = "4"; P[102] = "GQ]        e"; P[103] = 1
    P[104] = 45174; P[105] = 1
    P[106] = "https://dl-bs.ggpolarbear.com/live/ABHotUpdates/|https://core-bs.ggpolarbear.com/live/ABHotUpdates/|a4332cb1c1a84e51dd77441e4856ed5a"
    P[107] = "1.9393e7b8e53e8aeb"
    try:
        R = requests.post(
            "https://loginbp.ppmainecoonghj.com/MajorLogin",
            headers={
                "User-Agent": "UnityPlayer/2018.4.12f1 (UnityWebRequest/1.0, libcurl/8.5.0-DEV)",
                "Accept": "*/*",
                "Accept-Encoding": "deflate, gzip",
                "X-GA-SV": str(int(time.time())),
                "Authorization": "Bearer ",
                "X-GA": "v1 1",
                "ReleaseVersion": "OB56",
                "Content-Type": "application/x-www-form-urlencoded",
                "X-Unity-Version": "2018.4.12f1"
            },
            data=enc(b'Yg&tc%DEuh6%Zc^8', b'6oyZDr22E3ychjM%', pb(P)),
            verify=False, timeout=20
        )
    except:
        return _get_jwt_fallback_api(uid, pwd)
    if R.status_code not in (200, 201) or not R.content:
        return _get_jwt_fallback_api(uid, pwd)
    f = parse(strip_prefix(R.content))
    j = f.get(8, [None])[0]
    s = f.get(10, [None])[0]
    if not isinstance(j, bytes):
        return _get_jwt_fallback_api(uid, pwd)
    server = s.decode() if isinstance(s, bytes) else "https://clientbp.ppmainecoonghj.com"

    if not server.startswith("http"):
        server = "https://" + server

    try:
        jwt_token = j.decode("utf-8")
    except UnicodeDecodeError:
        return None

    return jwt_token, server

def _get_jwt_fallback_api(uid, pwd):
    try:
        r = requests.get(
            f"https://ff-jwt-api.lovable.app/api/public/token?uid={uid}&password={pwd}",
            timeout=15,
            verify=False,
        )
        if r.status_code == 200:
            d = r.json()
            tok = d.get("token")
            if tok:
                reg = str(d.get("region") or "BD").upper()
                if reg == "IND":
                    srv = "https://client.ind.freefiremobile.com"
                elif reg in {"BR", "US", "SAC", "NA"}:
                    srv = "https://client.us.freefiremobile.com"
                else:
                    srv = "https://clientbp.ppmainecoonghj.com"
                return tok, srv
    except Exception:
        pass
    return None

# ---------- Token loader with animation ----------
def load_tokens():
    toks = []
    if not os.path.exists("HTG.txt"):
        print(C.R + "\n[!] HTG.txt পাওয়া যায়নি!" + C.RST)
        return toks
    lines = [ln.strip() for ln in open("HTG.txt", "r", encoding="utf-8")]
    total = len([l for l in lines if l and not l.startswith("#") and ":" in l])
    print(C.Y + f"\n[i] মোট {total} টি অ্যাকাউন্ট পাওয়া গেছে" + C.RST)
    print(C.DIM + "    ─────────────────────────" + C.RST)
    idx = 0
    for ln in lines:
        ln = ln.strip()
        if not ln or ln.startswith("#") or ":" not in ln:
            continue
        uid, pwd = ln.split(":", 1)
        uid = uid.strip(); pwd = pwd.strip()
        if not uid or not pwd:
            continue
        idx += 1
        sys.stdout.write(f"\r{C.CY}[{idx}/{total}]{C.RST} Token আনছি → {uid} ...")
        sys.stdout.flush()
        res = get_jwt(uid, pwd)
        if res:
            toks.append((uid, res[0], res[1]))
            sys.stdout.write(f"\r{C.G}[{idx}/{total}] ✓ Success → {uid}{C.RST}\n")
        else:
            sys.stdout.write(f"\r{C.R}[{idx}/{total}] ✗ Failed  → {uid}{C.RST}\n")
        sys.stdout.flush()
    return toks

# ---------- Visit ----------
async def visit(session, token, server, uid, sem=None):
    H = {
        "Expect": "100-continue",
        "Authorization": f"Bearer {token}",
        "X-Unity-Version": "2018.4.11f1",
        "X-GA": "v1 1",
        "ReleaseVersion": "OB56",
        "Content-Type": "application/x-www-form-urlencoded",
        "User-Agent": "Dalvik/2.1.0 (Linux; U; Android 11; SM-A305F Build/RP1A.200720.012)",
        "Host": server.replace("https://", "").replace("http://", "").split("/")[0],
        "Connection": "Keep-Alive",
        "Accept-Encoding": "gzip"
    }
    p = enc(b'4>!?DMF*4U+:T$.4', b'tru1*eN!tIC.b}j~', pb({1: int(uid), 2: 7}))
    for attempt in range(2):
        try:
            if sem is not None:
                async with sem:
                    async with session.post(server + "/GetPlayerPersonalShow", headers=H, data=p, ssl=False, timeout=aiohttp.ClientTimeout(total=8, sock_connect=2, sock_read=5)) as r:
                        st = r.status
            else:
                async with session.post(server + "/GetPlayerPersonalShow", headers=H, data=p, ssl=False, timeout=aiohttp.ClientTimeout(total=8, sock_connect=2, sock_read=5)) as r:
                    st = r.status
            if st == 200:
                return 200
            if st == 429:
                return 429
            if attempt == 0:
                await asyncio.sleep(0.2)
                continue
            return st
        except Exception:
            if attempt == 0:
                await asyncio.sleep(0.2)
                continue
            return 0
    return 0

async def send(tokens, target, multiplier=100, concurrency=35, progress_cb=None):
    if not tokens:
        print(C.R + "\n[!] কোনো টোকেন নেই!" + C.RST)
        return 0, 0

    total_visits = len(tokens) * multiplier
    print(C.Y + f"\n[i] {len(tokens)} টোকেন × {multiplier} = {total_visits} ভিজিট (concurrency={concurrency})" + C.RST)
    print(C.DIM + "    ─────────────────────────" + C.RST)
    print(C.CY + f"\n[»] Target UID: {target}" + C.RST)
    print(C.CY + f"[»] মোট ভিজিট পাঠানো হবে: {total_visits}" + C.RST)
    print()

    sem = asyncio.Semaphore(concurrency)
    connector = aiohttp.TCPConnector(limit=concurrency * 2, ttl_dns_cache=1800)
    timeout = aiohttp.ClientTimeout(total=None)
    ok = 0
    done = 0
    start = time.time()

    async with aiohttp.ClientSession(connector=connector, timeout=timeout) as session:
        tasks = []
        for _ in range(multiplier):
            for _, tok, srv in tokens:
                tasks.append(asyncio.create_task(visit(session, tok, srv, target, sem=sem)))

        # live progress
        async def progress():
            nonlocal done, ok
            last_cb = 0.0
            while done < len(tasks):
                bar_len = 30
                filled = int(bar_len * done / len(tasks))
                bar = "█" * filled + "░" * (bar_len - filled)
                pct = done * 100 // len(tasks)
                sys.stdout.write(
                    f"\r{C.G}[{bar}]{C.RST} {C.Y}{pct}%{C.RST} "
                    f"{C.DIM}({done}/{len(tasks)}){C.RST} "
                    f"{C.CY}OK:{ok}{C.RST}"
                )
                sys.stdout.flush()
                now = time.time()
                if progress_cb is not None and (now - last_cb >= 1.5):
                    last_cb = now
                    try:
                        progress_cb(done, len(tasks), ok)
                    except Exception:
                        pass
                await asyncio.sleep(0.2)

        prog_task = asyncio.create_task(progress())

        for coro in asyncio.as_completed(tasks):
            r = await coro
            done += 1
            if r == 200:
                ok += 1

        await prog_task

    elapsed = time.time() - start
    print()
    print(C.DIM + "    ─────────────────────────" + C.RST)
    print(C.G + C.BOLD + f"    ✓ সম্পন্ন! {ok}/{total_visits} সফল" + C.RST)
    print(C.CY + f"    ⏱  সময়: {elapsed:.1f}s" + C.RST)
    print(C.DIM + "    ─────────────────────────" + C.RST)
    return ok, total_visits

# ---------- Main ----------
def main():
    name_show()
    type_text("  » Target UID দিন: ", 0.02, C.Y)
    target = input(C.G + "    ▶ " + C.RST).strip()
    if not target.isdigit():
        print(C.R + "\n[!] সঠিক UID দিন!" + C.RST)
        return

    print()
    loading_bar("JWT Tokens লোড হচ্ছে", 0.8, C.CY)
    tokens = load_tokens()
    print(C.G + f"\n[✓] মোট {len(tokens)} টি টোকেন প্রস্তুত" + C.RST)

    if not tokens:
        return

    asyncio.run(send(tokens, target, multiplier=100))
    print()

if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print(C.R + "\n\n[!] বন্ধ করা হয়েছে।" + C.RST)