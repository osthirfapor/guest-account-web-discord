#!/usr/bin/env python3
"""Free Fire OB55 — Auto Guest Account Creator & Nickname Manager (Standalone)

Built directly from verified OB55 / 1.132.21 Garena v2 & LoginBP endpoints:
  1. POST https://ffmconnect.live.gop.garenanow.com/api/v2/oauth/guest:register (HMAC-SHA256)
  2. POST https://ffmconnect.live.gop.garenanow.com/api/v2/oauth/guest/token:grant
  3. POST /GenerateNickname      (AES-128-CBC protobuf -> suggested clean nickname)
  4. POST /MajorRegister         (AES-128-CBC protobuf + dynamic XOR open_id -> FF account)
  5. POST /ChooseNewbieChoice    (AES-128-CBC protobuf -> newbie preset setup)
  6. POST /MajorLogin            (OB55 profile verification -> account_id + region)
  7. POST /CheckDirtyWords & /MajorModifyNickname (check/rename existing account)

Runs standalone in Termux / Linux / Windows / macOS using Python 3.
"""

from __future__ import annotations

import argparse
import getpass
import gzip
import hashlib
import hmac
import json
import os
import secrets
import subprocess
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
import zlib
from datetime import datetime, timezone
from typing import Any, Dict, List, Optional, Tuple, Union

AES_KEY = b"Yg&tc%DEuh6%Zc^8"
AES_IV = b"6oyZDr22E3ychjM%"

GARENA_APP_ID = 100067
GARENA_CLIENT_ID = "100067"
GARENA_CLIENT_SECRET = (
    "2ee44819e9b4598845141067b281621874d0d5d7af9d8f7e00c1e54715b7d1e3"
)
GARENA_GUEST_REGISTER_URLS = [
    "https://ffmconnect.live.gop.garenanow.com/api/v2/oauth/guest:register",
    "https://100067.connect.garena.com/api/v2/oauth/guest:register",
]
GARENA_GUEST_GRANT_V2_URLS = [
    "https://ffmconnect.live.gop.garenanow.com/api/v2/oauth/guest/token:grant",
    "https://100067.connect.garena.com/api/v2/oauth/guest/token:grant",
]
GARENA_GUEST_GRANT_V1_URL = "https://100067.connect.garena.com/oauth/guest/token/grant"

LOGIN_BASE_URLS = [
    "https://loginbp.ppmainecoonghj.com",
    "https://loginbp.ggblueshark.com",
]

RELEASE_VERSION = "OB55"
CLIENT_VERSION = "1.132.21"
CLIENT_VERSION_CODE = "2019121229"
SIGNATURE_MD5 = "7428b253defc164018c604a1ebbfebdf"
DEVICE_MODEL = "Xiaomi 25028RN03A"
OS_INFO = "Android OS 15 / API-35 (AP3A.240905.015.A2/A15.0.33.0.VGWMIXM)"
CARRIER = "Robi"
NETWORK_TYPE = "WIFI"
COUNTRY_CODE = "BD"

# Dynamic open_id XOR mask verified against OB55 HTTP#3 (/MajorRegister field 14)
OPENID_XOR_KEY = [
    0, 0, 0, 2, 0, 1, 7, 0,
    0, 0, 0, 0, 2, 0, 1, 7,
    0, 0, 0, 0, 0, 2, 0, 1,
    7, 0, 0, 0, 0, 0, 2, 0,
]

# Captured GGRE signature blob from OB55 /MajorRegister
OB55_REG_F22_GGRE_HEX = (
    "47475245010101008b020000284c46a0b0e854d0794714b880667c1089d5fe6e"
    "ad06c3d0c57c45ea13f19f5842cefdcc7c6154f4181fbde3a435753535b41c30"
    "7de8a0892fbd556fc2c1d491e09a13f950c48d6d550aebca15b1298275b8c214"
    "570211457d955d529ff38c9eb3956f9e0e4b30040a97c92dbe6b4ae8508e7c01"
    "c3b0a6cd600b8a8047079d032107b70e9e46659d3f3375d6159a5e0965eb3a00"
    "c582aabdba0086e6e28a9da7ba4b12d3d610655095dc836853b5d0e10a7e9fdc"
    "c109cc372218744d855e1645319ecbe07d197b05a046bba0f60fec3565438670"
    "13edf671959124d2f4cea096ab494e9e68f487b8b92fa4388ed83351d27fe71a"
    "91fd330780bead2b92344e921626f32568bd3c7b677bee34d60d882969fa1590"
    "c00a6f35c4d071da91e2d7794fcc08f8ba09d5694fc4e35ff7a73bc72533294f"
    "7bf1a84c346fad09a950cac1599f0c010cb8b5c2ac1be6dc427f3cdf398b183a"
    "e66d4097dff414a5a66249dd2f74547ad43f80efb0279c2177674a5a1bf59a65"
    "6706462fdca122d6cf82039cb1a3f6db20b157ce0dbf9e504e8d3664206efe17"
    "28eee5a99241191494fc3e4f75ca2a2efdd0c82ddc1d2aecfe9ad90467cdd8bc"
    "f1e293fbef767c84cb2cd9e7586bf38d11912982d480c29d8f4add46d704a93a"
    "7143cab100b5da5748a747c1fb6315581ceb312a3821973d0a11a0b064fc8fae"
    "46921879448d3eeebae020961f0f97c6c5809bddde40fab04a23f247ecadf7ee"
    "f4059778485461f7c22c82889d96b94715bb2ff08404ed65807d72dfa49e7c0d"
    "b29f5996457cde1e10e1853c567ec572b4617a95b57135ed7c487ad057896875"
    "85d8b6894c4ddea6280602e66a29d783ff1b1ffd7caaf05a9ccfded321cd4e84"
    "a7d06b84d5d1621e35ae50392dd9fc57f70b3c201e731fc9679f35a7851e67eb"
    "de22f5fd2d65c0698d1ad0099567a2fe1bf181d06754c43107b1855b95e2af"
)

MAJOR_LOGIN_PROFILES = [
    {
        "name": "ob55_capture_98",
        "f61": 12427,
        "f64": 12555,
        "f66": 12555,
        "f92": 10524,
        "f94": "KqsHT1hX/Cv0aukSA+i7dtXMaoAhsdGJM7Q/1SnuOvzmTztgbgFBduYuRhN2BnVWpseYRgW9zyONGzRxpfhAA6m/BSJkPxcX/l0IYiD+uZSYQXsf",
        "f102": "4552464307555b5433",
        "f104": 96475,
        "f107": "1.7808b26c4b1c200c",
        "include_env": True,
    },
    {
        "name": "ob55_capture_9",
        "f61": 12434,
        "f64": 12562,
        "f66": 12562,
        "f92": 10524,
        "f94": "KqsHT+5INsMhG6zM7jLQvdUrhQpQ5EvyHNVp42EQCZyFwej2i8n+8lF5oBOfxvDHzGFH2ytqRmEQTJi5LmuNX0j4OB7+TKhAy7zQUtANANtESckn",
        "f102": "46034c15075d090437",
        "f104": 38755,
        "f107": "1.7808b26c4b1c200c",
        "include_env": True,
    },
    {
        "name": "ob55_clean_minimal",
        "include_env": False,
    },
    {
        "name": "ob55_legacy_50839",
        "f61": 16811,
        "f64": 16939,
        "f66": 16939,
        "f92": 29750,
        "f94": "KqsHT5gPAErN2vGN86wspnIpwsMi460QRouphmL1GvMrUptuagMimazkMJBTgRt2xkl5+5DvoY7NcW46ePq+L1wDWidXdFo7pOANa4R9tA1mT2r7",
        "f102": "445d104453555c0766",
        "f104": 77780,
        "f107": "1.7808b26c4b1c2000c",
        "include_env": True,
    },
]

try:
    import requests as _requests
except ImportError:
    _requests = None


def _pkcs7_pad(data: bytes, block_size: int = 16) -> bytes:
    pad_len = block_size - (len(data) % block_size)
    return data + bytes([pad_len] * pad_len)


def aes_encrypt_cbc(raw: bytes, key: bytes = AES_KEY, iv: bytes = AES_IV) -> bytes:
    try:
        from Crypto.Cipher import AES  # type: ignore

        return AES.new(key, AES.MODE_CBC, iv).encrypt(_pkcs7_pad(raw, 16))
    except ImportError:
        pass
    try:
        from Crypto.Cipher import AES  # type: ignore

        return AES.new(key, AES.MODE_CBC, iv).encrypt(_pkcs7_pad(raw, 16))
    except ImportError:
        pass
    try:
        from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes  # type: ignore

        enc = Cipher(algorithms.AES(key), modes.CBC(iv)).encryptor()
        return enc.update(_pkcs7_pad(raw, 16)) + enc.finalize()
    except ImportError:
        pass
    proc = subprocess.run(
        ["openssl", "enc", "-e", "-aes-128-cbc", "-K", key.hex(), "-iv", iv.hex()],
        input=raw,
        capture_output=True,
    )
    if proc.returncode != 0:
        raise RuntimeError(
            "AES missing (`pip install pycryptodome` or `openssl`): "
            + proc.stderr.decode(errors="ignore")
        )
    return proc.stdout


def encode_varint(n: int) -> bytes:
    out = bytearray()
    n = int(n)
    if n < 0:
        n &= (1 << 64) - 1
    while True:
        b = n & 0x7F
        n >>= 7
        if n:
            out.append(b | 0x80)
        else:
            out.append(b)
            break
    return bytes(out)


def pb_varint(field_num: int, val: int) -> bytes:
    return encode_varint((field_num << 3) | 0) + encode_varint(val)


def pb_bytes(field_num: int, val: bytes) -> bytes:
    return encode_varint((field_num << 3) | 2) + encode_varint(len(val)) + val


def pb_str(field_num: int, val: str) -> bytes:
    return pb_bytes(field_num, val.encode("utf-8"))


def read_varint(buf: bytes, idx: int) -> Tuple[int, int]:
    res, shift = 0, 0
    while True:
        b = buf[idx]
        idx += 1
        res |= (b & 0x7F) << shift
        if not (b & 0x80):
            return res, idx
        shift += 7


def decode_pb(buf: bytes) -> Dict[int, Union[int, bytes]]:
    idx, length = 0, len(buf)
    out: Dict[int, Union[int, bytes]] = {}
    while idx < length:
        tag, idx = read_varint(buf, idx)
        field_num, wire_type = tag >> 3, tag & 7
        if field_num == 0:
            break
        if wire_type == 0:
            val, idx = read_varint(buf, idx)
            out[field_num] = val
        elif wire_type == 1:
            out[field_num] = buf[idx : idx + 8]
            idx += 8
        elif wire_type == 2:
            ln, idx = read_varint(buf, idx)
            out[field_num] = buf[idx : idx + ln]
            idx += ln
        elif wire_type == 5:
            out[field_num] = buf[idx : idx + 4]
            idx += 4
        else:
            break
    return out


def _pb_str(d: Dict[int, Union[int, bytes]], fn: int, default: str = "") -> str:
    val = d.get(fn)
    if isinstance(val, (bytes, bytearray)):
        return bytes(val).decode("utf-8", "replace")
    return default


def _pb_int(d: Dict[int, Union[int, bytes]], fn: int, default: int = 0) -> int:
    val = d.get(fn)
    return val if isinstance(val, int) else default


def _xor_encrypt_open_id(open_id: str) -> bytes:
    raw = open_id.encode("utf-8")
    return bytes(b ^ OPENID_XOR_KEY[i % len(OPENID_XOR_KEY)] ^ 48 for i, b in enumerate(raw))


def _garena_signature(raw_json_bytes: bytes) -> str:
    return hmac.new(
        GARENA_CLIENT_SECRET.encode("utf-8"),
        raw_json_bytes,
        hashlib.sha256,
    ).hexdigest()


def _http_post(url: str, body: bytes, headers: Dict[str, str], timeout: int = 20) -> Tuple[int, bytes]:
    if _requests is not None:
        resp = _requests.post(url, data=body, headers=headers, timeout=timeout)
        content = resp.content
        if content.startswith(b"\x1f\x8b"):
            content = gzip.decompress(content)
        return resp.status_code, content
    req = urllib.request.Request(url, data=body, headers=headers, method="POST")
    try:
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            enc = (resp.headers.get("Content-Encoding") or "").lower()
            content = resp.read()
            if enc == "deflate" and content:
                try:
                    content = zlib.decompress(content)
                except zlib.error:
                    content = zlib.decompress(content, -zlib.MAX_WBITS)
            if content.startswith(b"\x1f\x8b"):
                content = gzip.decompress(content)
            return resp.status, content
    except urllib.error.HTTPError as exc:
        return exc.code, exc.read()


def unity_headers(jwt_token: str = "") -> Dict[str, str]:
    auth = f"Bearer {jwt_token}" if jwt_token else "Bearer "
    return {
        "User-Agent": "UnityPlayer/2018.4.12f1 (UnityWebRequest/1.0, libcurl/8.5.0-DEV)",
        "Accept": "*/*",
        "Accept-Encoding": "deflate, gzip",
        "X-GA-SV": str(int(time.time())),
        "Authorization": auth,
        "X-GA": "v1 1",
        "ReleaseVersion": RELEASE_VERSION,
        "Content-Type": "application/x-www-form-urlencoded",
        "X-Unity-Version": "2018.4.12f1",
    }


def garena_form_headers() -> Dict[str, str]:
    return {
        "Content-Type": "application/x-www-form-urlencoded",
        "User-Agent": f"GarenaMSDK/4.0.19P10(I2404 ;Android 15;en;{COUNTRY_CODE};)",
        "Accept-Encoding": "gzip",
    }


def garena_json_headers(signature: str = "") -> Dict[str, str]:
    hdrs = {
        "Content-Type": "application/json; charset=utf-8",
        "Accept": "application/json",
        "Accept-Encoding": "gzip",
        "User-Agent": f"GarenaMSDK/4.0.19P10(I2404 ;Android 15;en;{COUNTRY_CODE};)",
    }
    if signature:
        hdrs["Authorization"] = f"Signature {signature}"
    return hdrs


def register_garena_guest(password: Optional[str] = None) -> Tuple[str, str]:
    raw_pw = password or f"FF_OB55_{secrets.token_hex(6)}"
    pw_hash = hashlib.sha256(raw_pw.encode("utf-8")).hexdigest().upper()
    payload = {
        "app_id": GARENA_APP_ID,
        "client_type": 2,
        "source": 2,
        "password": pw_hash,
    }
    body = json.dumps(payload, separators=(",", ":")).encode("utf-8")
    hdrs = garena_json_headers(_garena_signature(body))

    last_status, last_raw = 0, b""
    for url in GARENA_GUEST_REGISTER_URLS:
        status, raw = _http_post(url, body, hdrs)
        last_status, last_raw = status, raw
        if status == 200 and raw:
            try:
                data = json.loads(raw.decode("utf-8"))
                uid_val = (data.get("data") or {}).get("uid") or data.get("uid")
                if uid_val:
                    return str(uid_val), pw_hash
            except Exception:
                pass
    raise RuntimeError(f"Garena guest register HTTP {last_status}: {last_raw[:300]!r}")


def guest_oauth_grant(uid: str, password: str) -> Dict[str, Any]:
    # Try v2 JSON endpoint first
    try:
        uid_val: Any = int(uid) if str(uid).isdigit() else str(uid)
    except Exception:
        uid_val = str(uid)
    v2_body = json.dumps(
        {
            "client_id": GARENA_APP_ID,
            "client_secret": GARENA_CLIENT_SECRET,
            "client_type": 2,
            "password": password,
            "response_type": "token",
            "uid": uid_val,
        },
        separators=(",", ":"),
    ).encode("utf-8")
    v2_hdrs = garena_json_headers()
    last_err = ""
    for url in GARENA_GUEST_GRANT_V2_URLS:
        status, raw = _http_post(url, v2_body, v2_hdrs)
        if status == 200 and raw:
            try:
                parsed = json.loads(raw.decode("utf-8"))
                inner = parsed.get("data") if isinstance(parsed.get("data"), dict) else parsed
                if isinstance(inner, dict) and inner.get("access_token") and inner.get("open_id"):
                    return inner
                last_err = f"{url} -> {parsed}"
            except Exception as exc:
                last_err = f"{url} parse error: {exc}"
        else:
            last_err = f"{url} HTTP {status}: {raw[:200]!r}"

    # Fallback to v1 form endpoint
    form = urllib.parse.urlencode(
        {
            "uid": uid,
            "password": password,
            "response_type": "token",
            "client_type": "2",
            "client_id": GARENA_CLIENT_ID,
            "client_secret": GARENA_CLIENT_SECRET,
        }
    ).encode("utf-8")
    status, raw = _http_post(GARENA_GUEST_GRANT_V1_URL, form, garena_form_headers())
    if status != 200:
        raise RuntimeError(f"Guest OAuth HTTP {status}: {raw[:300]!r} ({last_err})")
    data = json.loads(raw.decode("utf-8"))
    if "access_token" not in data:
        raise RuntimeError(f"Guest OAuth failed: {data}")
    return data


def _post_loginbp(path: str, pb_payload: bytes, jwt_token: str = "") -> Tuple[int, bytes]:
    enc = aes_encrypt_cbc(pb_payload)
    hdrs = unity_headers(jwt_token)
    last = (0, b"")
    for base in LOGIN_BASE_URLS:
        st, raw = _http_post(f"{base}{path}", enc, hdrs)
        last = (st, raw)
        if st == 200 and raw:
            return st, raw
    return last


def generate_nickname(open_id: str, lang: str = "en") -> str:
    pb = pb_str(1, lang) + pb_str(2, open_id)
    st, raw = _post_loginbp("/GenerateNickname", pb)
    if st != 200 or not raw:
        return f"Player_{secrets.token_hex(3)}"
    return _pb_str(decode_pb(raw), 1) or f"Player_{secrets.token_hex(3)}"


def major_register(
    nickname: str,
    access_token: str,
    open_id: str,
    character_id: int = 102000007,
) -> int:
    f14_enc = _xor_encrypt_open_id(open_id)
    pb = b"".join([
        pb_str(1, nickname),
        pb_str(2, access_token),
        pb_str(3, open_id),
        pb_varint(5, character_id),
        pb_varint(6, 4),
        pb_varint(7, 1),
        pb_varint(13, 1),
        pb_bytes(14, f14_enc),
        pb_str(15, "en"),
        pb_varint(16, 1),
        pb_str(20, CLIENT_VERSION),
        pb_varint(21, 1),
        pb_bytes(22, bytes.fromhex(OB55_REG_F22_GGRE_HEX)),
    ])
    st, raw = _post_loginbp("/MajorRegister", pb)
    if st != 200 or not raw:
        raise RuntimeError(f"/MajorRegister HTTP {st}: {raw[:200]!r}")
    resp = decode_pb(raw)
    account_id = _pb_int(resp, 3)
    if not account_id:
        raise RuntimeError(f"/MajorRegister did not return account_id: {resp}")
    return account_id


def choose_newbie_choice(account_id: int, choice: int = 1) -> bool:
    pb = pb_varint(1, account_id) + pb_varint(2, choice) + pb_varint(3, 3)
    st, _ = _post_loginbp("/ChooseNewbieChoice", pb)
    return st == 200


def _detect_public_ip(default_ip: str = "37.111.214.254") -> str:
    try:
        req = urllib.request.Request("https://api.ipify.org", method="GET")
        with urllib.request.urlopen(req, timeout=1.8) as resp:
            ip = resp.read().decode("utf-8", "ignore").strip()
            if ip and ip.count(".") == 3 and len(ip) <= 15:
                return ip
    except Exception:
        pass
    return default_ip


def build_major_login_pb(
    access_token: str,
    open_id: str,
    client_ts: Optional[int] = None,
    profile: Optional[Dict[str, Any]] = None,
    client_ip: str = "37.111.214.254",
) -> bytes:
    ts = int(client_ts if client_ts is not None else time.time())
    now_str = datetime.fromtimestamp(ts, tz=timezone.utc).strftime("%Y-%m-%d %H:%M:%S")
    prof = profile or MAJOR_LOGIN_PROFILES[0]
    parts = [
        pb_str(3, now_str),
        pb_str(4, "free fire"),
        pb_varint(5, 1),
        pb_str(7, CLIENT_VERSION),
        pb_str(8, OS_INFO),
        pb_str(9, "Handheld"),
        pb_str(10, CARRIER),
        pb_str(11, NETWORK_TYPE),
        pb_varint(12, 1639),
        pb_varint(13, 720),
        pb_str(14, "320"),
        pb_str(15, "ARM64 FP ASIMD AES | 1820 | 8"),
        pb_varint(16, 3794),
        pb_str(17, "Mali-G57"),
        pb_str(18, "OpenGL ES 3.2 v1.r49p1-04eac0.c82d7dfafb554e451d70465a9a21fa98"),
        pb_str(19, "Google|f2e2780d-889e-48dc-8895-694577b25098"),
        pb_str(20, client_ip),
        pb_str(21, "en"),
        pb_str(22, open_id),
        pb_str(23, "4"),
        pb_str(24, "Handheld"),
        pb_str(25, DEVICE_MODEL),
        pb_str(26, COUNTRY_CODE),
        pb_str(29, access_token),
        pb_varint(30, 1),
        pb_str(41, CARRIER),
        pb_str(42, NETWORK_TYPE),
        pb_str(57, SIGNATURE_MD5),
        pb_str(81, "64"),
        pb_str(83, CLIENT_VERSION_CODE),
        pb_str(93, "android"),
    ]
    if prof.get("include_env", True):
        parts.extend(
            [
                pb_varint(60, 50839),
                pb_varint(61, int(prof.get("f61", 12427))),
                pb_varint(62, 1325),
                pb_varint(64, int(prof.get("f64", 12555))),
                pb_varint(65, 50839),
                pb_varint(66, int(prof.get("f66", 12555))),
                pb_varint(67, 50839),
                pb_varint(73, 2),
                pb_str(74, "/data/app/~~OzuwJyb-yMDTzeAAgAnMSQ==/com.dts.freefireth-T86yvy51mxKWTW0ZF6A5bQ==/lib/arm64"),
                pb_varint(76, 1),
                pb_str(77, "b8e0cd5e295eee42f5860d3c86e483dd|/data/app/~~OzuwJyb-yMDTzeAAgAnMSQ==/com.dts.freefireth-T86yvy51mxKWTW0ZF6A5bQ==/base.apk"),
                pb_varint(78, 3),
                pb_varint(79, 2),
                pb_varint(85, 3),
                pb_str(86, "OpenGLES2"),
                pb_varint(87, 8191),
                pb_varint(88, 4),
                pb_varint(92, int(prof.get("f92", 10524))),
                pb_str(94, str(prof["f94"])),
                pb_varint(95, 111207),
                pb_str(96, '{"cur_rate":[60,90,120],"support_etc2":false}'),
                pb_varint(97, 1),
                pb_varint(98, 1),
                pb_str(99, "4"),
                pb_str(100, "4"),
                pb_bytes(102, bytes.fromhex(str(prof["f102"]))),
                pb_varint(104, int(prof.get("f104", 96475))),
                pb_varint(105, 1),
                pb_str(106, "https://dl-bs.ggpolarbear.com/live/ABHotUpdates/|https://core-bs.ggpolarbear.com/live/ABHotUpdates/|ac2c27398b1d5d95a4b6b6e04fa94066"),
                pb_str(107, str(prof.get("f107", "1.7808b26c4b1c200c"))),
            ]
        )
    return b"".join(parts)


def _extract_major_login_error(raw: bytes) -> str:
    if not raw:
        return "empty response"
    pb_data = raw[64:] if len(raw) > 64 else raw
    try:
        f = decode_pb(pb_data)
        if isinstance(f.get(13), (bytes, bytearray)):
            sub13 = decode_pb(bytes(f[13]))
            msg = _pb_str(sub13, 4)
            code = _pb_int(sub13, 2)
            if msg:
                return f"{msg} (code={code})" if code else msg
        for fn in (4, 13, 14):
            s = _pb_str(f, fn)
            if s:
                return s
    except Exception:
        pass
    txt = raw.decode("utf-8", "ignore")
    if "Protection Bypass" in txt:
        return "Protection Bypass"
    return repr(raw[:120])


def major_login(access_token: str, open_id: str) -> Dict[str, Any]:
    client_ip = _detect_public_ip()
    last_err = ""
    hdrs = unity_headers()
    for p_idx, prof in enumerate(MAJOR_LOGIN_PROFILES):
        pb = build_major_login_pb(
            access_token, open_id, client_ts=int(time.time()), profile=prof, client_ip=client_ip
        )
        enc = aes_encrypt_cbc(pb)
        for base in LOGIN_BASE_URLS:
            st, raw = _http_post(f"{base}/MajorLogin", enc, hdrs)
            if st == 200 and raw:
                pb_data = raw[64:] if len(raw) > 64 else raw
                f = decode_pb(pb_data)
                jwt = _pb_str(f, 8)
                if jwt:
                    return {
                        "account_id": _pb_int(f, 1),
                        "region": _pb_str(f, 2) or _pb_str(f, 7) or _pb_str(f, 3) or COUNTRY_CODE,
                        "jwt_token": jwt,
                        "server_url": (_pb_str(f, 10) or "https://clientbp.ppmainecoonghj.com").rstrip("/"),
                    }
                last_err = f"{base} [{prof['name']}]: {_extract_major_login_error(raw)}"
                if "Protection Bypass" in last_err:
                    break
            else:
                last_err = f"{base} HTTP {st}: {raw[:120]!r}"
        if p_idx < len(MAJOR_LOGIN_PROFILES) - 1:
            time.sleep(0.5)
    raise RuntimeError(f"/MajorLogin failed ({last_err})")


def check_dirty_words(server_url: str, jwt_token: str, name: str) -> Tuple[bool, int]:
    pb = pb_str(1, name) + pb_varint(2, 1)
    st, _ = _http_post(f"{server_url}/CheckDirtyWords", aes_encrypt_cbc(pb), unity_headers(jwt_token))
    return st == 200, st


def modify_nickname(server_url: str, jwt_token: str, new_name: str) -> Tuple[bool, int, bytes]:
    pb = pb_str(1, new_name) + pb_varint(2, 1)
    st, raw = _http_post(f"{server_url}/MajorModifyNickname", aes_encrypt_cbc(pb), unity_headers(jwt_token))
    return st == 200, st, raw


def create_new_guest_account(custom_nick: str = "") -> Dict[str, Any]:
    print("[1/5] Registering fresh Garena Guest UID (v2 API) ...")
    uid, pw = register_garena_guest()
    oauth = guest_oauth_grant(uid, pw)
    access_token = oauth["access_token"]
    open_id = oauth["open_id"]

    nick = custom_nick.strip() or generate_nickname(open_id)
    print(f"[2/5] Selected Nickname: {nick}")

    print("[3/5] Calling /MajorRegister ...")
    account_id = major_register(nick, access_token, open_id)

    print("[4/5] Calling /ChooseNewbieChoice ...")
    choose_newbie_choice(account_id, choice=1)

    print("[5/5] Verifying via /MajorLogin ...")
    login_info: Dict[str, Any] = {"account_id": account_id, "region": COUNTRY_CODE, "server_url": ""}
    try:
        login_info = major_login(access_token, open_id)
    except Exception as exc:
        print(f"[WARN] Account created (UID={uid}, ID={account_id}), /MajorLogin verify skipped: {exc}")

    return {
        "uid": uid,
        "password": pw,
        "open_id": open_id,
        "account_id": account_id or login_info["account_id"],
        "nickname": nick,
        "region": login_info.get("region") or COUNTRY_CODE,
        "server_url": login_info.get("server_url") or "",
        "created_at_utc": datetime.now(tz=timezone.utc).strftime("%Y-%m-%d %H:%M:%S UTC"),
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="Free Fire OB55 — Auto Guest Account Creator & Nickname Manager")
    parser.add_argument("--create", type=int, default=0, help="Create N new Guest accounts and save to --out")
    parser.add_argument("--nick", default="", help="Preferred nickname when creating 1 account")
    parser.add_argument("--check-nick", default="", help="Check nickname via /CheckDirtyWords")
    parser.add_argument("--rename", default="", help="Attempt /MajorModifyNickname on --uid/--password")
    parser.add_argument("--uid", default="", help="Existing Guest UID (for --check-nick / --rename)")
    parser.add_argument("--password", default="", help="Existing Guest Password")
    parser.add_argument("--out", default="created_accounts.json", help="Output JSON file for created accounts")
    args = parser.parse_args()

    if args.create > 0:
        results: List[Dict[str, Any]] = []
        if os.path.exists(args.out):
            try:
                results = json.loads(open(args.out, "r", encoding="utf-8").read())
            except Exception:
                results = []
        for idx in range(args.create):
            print(f"\n=== Creating Account {idx + 1}/{args.create} ===")
            acc = create_new_guest_account(args.nick if args.create == 1 else "")
            results.append(acc)
            with open(args.out, "w", encoding="utf-8") as f:
                json.dump(results, f, indent=2, ensure_ascii=False)
            print(f"[CREATED] UID={acc['uid']} | PASS={acc['password']} | ACCOUNT_ID={acc['account_id']} | NICK={acc['nickname']}")
        return 0

    if args.check_nick or args.rename:
        uid = (args.uid or input("Guest UID: ")).strip()
        pw = (args.password or getpass.getpass("Guest Password: ")).strip()
        oauth = guest_oauth_grant(uid, pw)
        sess = major_login(oauth["access_token"], oauth["open_id"])
        if args.check_nick:
            ok, st = check_dirty_words(sess["server_url"], sess["jwt_token"], args.check_nick)
            print(f"/CheckDirtyWords '{args.check_nick}': ok={ok} (HTTP {st})")
        if args.rename:
            ok_chk, st_chk = check_dirty_words(sess["server_url"], sess["jwt_token"], args.rename)
            print(f"/CheckDirtyWords: ok={ok_chk} (HTTP {st_chk})")
            ok, st, raw = modify_nickname(sess["server_url"], sess["jwt_token"], args.rename)
            print(f"/MajorModifyNickname '{args.rename}': ok={ok} (HTTP {st}) {raw[:120]!r}")
        return 0

    while True:
        print("\n--- Guest Account Creator & Nickname Menu ---")
        print("  1. Create 1 New Guest Account (+ /MajorRegister)")
        print("  2. Batch Create N Guest Accounts")
        print("  3. Check Nickname (/CheckDirtyWords) or Rename (/MajorModifyNickname)")
        print("  0. Exit")
        ch = input("Select [0-3]: ").strip()
        if ch == "0":
            break
        if ch in ("1", "2"):
            n = 1 if ch == "1" else int(input("How many accounts? [1-20]: ").strip() or "1")
            custom = input("Custom Nickname (blank = auto /GenerateNickname): ").strip() if n == 1 else ""
            existing: List[Dict[str, Any]] = []
            if os.path.exists(args.out):
                try:
                    existing = json.loads(open(args.out, "r", encoding="utf-8").read())
                except Exception:
                    existing = []
            for i in range(n):
                print(f"\n=== Account {i + 1}/{n} ===")
                try:
                    acc = create_new_guest_account(custom if n == 1 else "")
                    existing.append(acc)
                    with open(args.out, "w", encoding="utf-8") as f:
                        json.dump(existing, f, indent=2, ensure_ascii=False)
                    print(f"[SAVED -> {args.out}] UID={acc['uid']} | PASS={acc['password']} | ID={acc['account_id']} | NICK={acc['nickname']}")
                except Exception as exc:
                    print(f"[ERROR] {exc}")
        elif ch == "3":
            uid = input("Guest UID: ").strip()
            pw = getpass.getpass("Guest Password: ").strip()
            new_nick = input("Nickname to check/apply: ").strip()
            if uid and pw and new_nick:
                oauth = guest_oauth_grant(uid, pw)
                sess = major_login(oauth["access_token"], oauth["open_id"])
                ok_chk, st_chk = check_dirty_words(sess["server_url"], sess["jwt_token"], new_nick)
                print(f"/CheckDirtyWords: ok={ok_chk} (HTTP {st_chk})")
                if input("Apply /MajorModifyNickname now? [y/N]: ").strip().lower() == "y":
                    ok, st, raw = modify_nickname(sess["server_url"], sess["jwt_token"], new_nick)
                    print(f"/MajorModifyNickname: ok={ok} (HTTP {st}) {raw[:120]!r}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
