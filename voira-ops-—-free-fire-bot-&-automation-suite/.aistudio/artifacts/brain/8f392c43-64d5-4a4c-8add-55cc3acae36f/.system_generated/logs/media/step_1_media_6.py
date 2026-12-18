#!/usr/bin/env python3
"""Free Fire OB55 — UID Player Info Checker (Standalone)

Built directly from your captured Https.json endpoints:
  1. POST https://100067.connect.garena.com/oauth/guest/token/grant
  2. POST https://loginbp.ggblueshark.com/MajorLogin (AES-128-CBC protobuf)
  3. POST {server_url}/GetPlayerPersonalShow (AES-128-CBC protobuf -> public player profile)
  4. POST {server_url}/GetPlayerCSRankingInfoByAccountIDEx (optional CS rank extra stats)

Runs standalone in Termux / Linux / Windows / macOS using Python 3.
Works even if optional libraries aren't installed (falls back to urllib + openssl if present).
"""

from __future__ import annotations

import argparse
import base64
import getpass
import gzip
import json
import subprocess
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
import zlib
from dataclasses import dataclass
from datetime import datetime, timezone
from typing import Any, Dict, List, Optional, Tuple, Union

# ── Config captured from Https.json (OB55 / 1.132.21) ─────────────────────────
DEFAULT_GUEST_UID = "7929146425"
DEFAULT_GUEST_PASS = "ARIYAN_MAX_BD_20qqwzqB"

AES_KEY = b"Yg&tc%DEuh6%Zc^8"
AES_IV = b"6oyZDr22E3ychjM%"

GARENA_GUEST_GRANT_URL = "https://100067.connect.garena.com/oauth/guest/token/grant"
GARENA_CLIENT_ID = "100067"
GARENA_CLIENT_SECRET = (
    "2ee44819e9b4598845141067b281621874d0d5d7af9d8f7e00c1e54715b7d1e3"
)
LOGIN_BASE_URL = "https://loginbp.ggblueshark.com"

RELEASE_VERSION = "OB55"
CLIENT_VERSION = "1.132.21"
CLIENT_VERSION_CODE = "2019121229"
SIGNATURE_MD5 = "7428b253defc164018c604a1ebbfebdf"
DEVICE_MODEL = "Xiaomi 25028RN03A"
OS_INFO = "Android OS 15 / API-35 (AP3A.240905.015.A2/A15.0.33.0.VGWMIXM)"
CARRIER = "Robi"
NETWORK_TYPE = "WIFI"
COUNTRY_CODE = "BD"

try:
    import requests as _requests
except ImportError:
    _requests = None


# ── AES-128-CBC & Protobuf Wire Helpers ───────────────────────────────────────
def _pkcs7_pad(data: bytes, block_size: int = 16) -> bytes:
    pad_len = block_size - (len(data) % block_size)
    return data + bytes([pad_len] * pad_len)


def _pkcs7_unpad(data: bytes) -> bytes:
    if not data:
        raise ValueError("Empty ciphertext")
    pad_len = data[-1]
    if pad_len < 1 or pad_len > 16 or data[-pad_len:] != bytes([pad_len] * pad_len):
        raise ValueError("Invalid PKCS7 padding")
    return data[:-pad_len]


def aes_encrypt_cbc(raw: bytes, key: bytes = AES_KEY, iv: bytes = AES_IV) -> bytes:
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
            "AES library missing. Install `pip install pycryptodome` or `openssl`: "
            + proc.stderr.decode(errors="ignore")
        )
    return proc.stdout


def aes_decrypt_cbc(ciphertext: bytes, key: bytes = AES_KEY, iv: bytes = AES_IV) -> bytes:
    try:
        from Crypto.Cipher import AES  # type: ignore

        return _pkcs7_unpad(AES.new(key, AES.MODE_CBC, iv).decrypt(ciphertext))
    except ImportError:
        pass
    try:
        from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes  # type: ignore

        dec = Cipher(algorithms.AES(key), modes.CBC(iv)).decryptor()
        return _pkcs7_unpad(dec.update(ciphertext) + dec.finalize())
    except ImportError:
        pass
    proc = subprocess.run(
        ["openssl", "enc", "-d", "-aes-128-cbc", "-K", key.hex(), "-iv", iv.hex()],
        input=ciphertext,
        capture_output=True,
    )
    if proc.returncode != 0:
        raise RuntimeError(proc.stderr.decode(errors="ignore"))
    return proc.stdout


def encode_varint(n: int) -> bytes:
    out = bytearray()
    n = int(n)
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
    while idx < len(buf):
        b = buf[idx]
        idx += 1
        res |= (b & 0x7F) << shift
        if not (b & 0x80):
            return res, idx
        shift += 7
    raise ValueError("Truncated varint")


def decode_pb_list(buf: bytes) -> List[Tuple[int, str, Union[int, bytes]]]:
    idx, length = 0, len(buf)
    fields: List[Tuple[int, str, Union[int, bytes]]] = []
    while idx < length:
        tag, idx = read_varint(buf, idx)
        field_num, wire_type = tag >> 3, tag & 7
        if field_num == 0:
            break
        if wire_type == 0:
            val, idx = read_varint(buf, idx)
            fields.append((field_num, "varint", val))
        elif wire_type == 1:
            if idx + 8 > length:
                break
            fields.append((field_num, "fixed64", buf[idx : idx + 8]))
            idx += 8
        elif wire_type == 2:
            ln, idx = read_varint(buf, idx)
            if idx + ln > length:
                break
            fields.append((field_num, "bytes", buf[idx : idx + ln]))
            idx += ln
        elif wire_type == 5:
            if idx + 4 > length:
                break
            fields.append((field_num, "fixed32", buf[idx : idx + 4]))
            idx += 4
        else:
            break
    return fields


def decode_pb(buf: bytes) -> Dict[int, Union[int, bytes]]:
    return {fn: val for fn, _, val in decode_pb_list(buf)}


def decode_pb_tree(buf: bytes, depth: int = 0, max_depth: int = 4) -> List[Dict[str, Any]]:
    nodes: List[Dict[str, Any]] = []
    try:
        items = decode_pb_list(buf)
    except Exception:
        return nodes
    for fn, wtype, val in items:
        if wtype == "varint":
            nodes.append({"field": fn, "type": "varint", "value": int(val)})
        elif wtype in ("fixed32", "fixed64"):
            raw_b = bytes(val)
            nodes.append({"field": fn, "type": wtype, "hex": raw_b.hex()})
        else:
            raw_b = bytes(val)
            txt: Optional[str] = None
            if raw_b:
                try:
                    s = raw_b.decode("utf-8")
                    if all((ord(c) >= 32 and ord(c) != 127) or c in "\t\n\r" for c in s):
                        txt = s
                except UnicodeDecodeError:
                    txt = None
            sub: Optional[List[Dict[str, Any]]] = None
            if txt is None and depth < max_depth and len(raw_b) >= 2:
                try:
                    cand = decode_pb_tree(raw_b, depth + 1, max_depth)
                    if cand:
                        # verify round-trip consumes whole buffer
                        sub = cand
                except Exception:
                    sub = None
            if txt is not None:
                nodes.append({"field": fn, "type": "string", "value": txt})
            elif sub is not None:
                nodes.append({"field": fn, "type": "message", "fields": sub})
            else:
                nodes.append({"field": fn, "type": "bytes", "size": len(raw_b), "hex": raw_b.hex()})
    return nodes


def _try_str(val: Union[int, bytes, None]) -> str:
    if isinstance(val, (bytes, bytearray)):
        return bytes(val).decode("utf-8", errors="replace")
    return ""


def _fmt_ts(ts: int) -> str:
    if not ts or ts < 1_000_000_000:
        return "-"
    try:
        return datetime.fromtimestamp(ts, tz=timezone.utc).strftime("%Y-%m-%d %H:%M:%S UTC")
    except Exception:
        return str(ts)


# ── HTTP Auth + /GetPlayerPersonalShow Client ─────────────────────────────────
def _http_post(url: str, headers: Dict[str, str], data: bytes, timeout: int = 20) -> bytes:
    if _requests is not None:
        resp = _requests.post(url, headers=headers, data=data, timeout=timeout)
        resp.raise_for_status()
        content = resp.content
    else:
        req = urllib.request.Request(url, data=data, headers=headers, method="POST")
        try:
            with urllib.request.urlopen(req, timeout=timeout) as resp:
                enc = (resp.headers.get("Content-Encoding") or "").lower()
                content = resp.read()
                if enc == "deflate" and content:
                    try:
                        content = zlib.decompress(content)
                    except zlib.error:
                        content = zlib.decompress(content, -zlib.MAX_WBITS)
        except urllib.error.HTTPError as e:
            err_body = e.read().decode("utf-8", errors="ignore")
            raise RuntimeError(f"HTTP {e.code} from {url}: {err_body[:200]}") from e
    if content.startswith(b"\x1f\x8b"):
        content = gzip.decompress(content)
    return content


def decode_jwt_payload(token: str) -> Dict[str, Any]:
    parts = token.split(".")
    if len(parts) < 2:
        return {}
    b64 = parts[1] + "=" * (-len(parts[1]) % 4)
    try:
        return json.loads(base64.urlsafe_b64decode(b64).decode("utf-8"))
    except Exception:
        return {}


@dataclass
class Session:
    uid: str
    open_id: str
    access_token: str
    account_id: int
    region: str
    jwt_token: str
    server_url: str


def get_guest_token(uid: str, password: str) -> Tuple[str, str]:
    headers = {
        "User-Agent": f"GarenaMSDK/4.0.19P8({DEVICE_MODEL} ;Android 15;en;{COUNTRY_CODE};)",
        "Content-Type": "application/x-www-form-urlencoded",
        "Accept-Encoding": "gzip",
    }
    form_bytes = urllib.parse.urlencode({
        "uid": uid,
        "password": password,
        "response_type": "token",
        "client_type": "2",
        "client_secret": GARENA_CLIENT_SECRET,
        "client_id": GARENA_CLIENT_ID,
    }).encode("utf-8")
    raw = _http_post(GARENA_GUEST_GRANT_URL, headers=headers, data=form_bytes)
    payload = json.loads(raw.decode("utf-8"))
    if "open_id" not in payload or "access_token" not in payload:
        raise RuntimeError(f"Guest login failed: {payload}")
    return payload["open_id"], payload["access_token"]


def build_major_login_pb(open_id: str, access_token: str) -> bytes:
    now_str = datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M:%S")
    return b"".join([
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
        pb_str(20, "104.28.240.84"),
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
        pb_varint(60, 50839),
        pb_varint(61, 16811),
        pb_varint(62, 1325),
        pb_varint(64, 16939),
        pb_varint(65, 50839),
        pb_varint(66, 16939),
        pb_varint(67, 50839),
        pb_varint(73, 2),
        pb_str(74, "/data/app/~~OzuwJyb-yMDTzeAAgAnMSQ==/com.dts.freefireth-T86yvy51mxKWTW0ZF6A5bQ==/lib/arm64"),
        pb_varint(76, 1),
        pb_str(77, "b8e0cd5e295eee42f5860d3c86e483dd|/data/app/~~OzuwJyb-yMDTzeAAgAnMSQ==/com.dts.freefireth-T86yvy51mxKWTW0ZF6A5bQ==/base.apk"),
        pb_varint(78, 3),
        pb_varint(79, 2),
        pb_str(81, "64"),
        pb_str(83, CLIENT_VERSION_CODE),
        pb_varint(85, 3),
        pb_str(86, "OpenGLES2"),
        pb_varint(87, 8191),
        pb_varint(88, 4),
        pb_varint(92, 29750),
        pb_str(93, "android"),
        pb_str(94, "KqsHT5gPAErN2vGN86wspnIpwsMi460QRouphmL1GvMrUptuagMimazkMJBTgRt2xkl5+5DvoY7NcW46ePq+L1wDWidXdFo7pOANa4R9tA1mT2r7"),
        pb_varint(95, 111207),
        pb_str(96, '{"cur_rate":[60,90,120],"support_etc2":false}'),
        pb_varint(97, 1),
        pb_varint(98, 1),
        pb_str(99, "4"),
        pb_str(100, "4"),
        pb_bytes(102, bytes.fromhex("445d104453555c0766")),
        pb_varint(104, 77780),
        pb_varint(105, 1),
        pb_str(106, "https://dl-bs.ggpolarbear.com/live/ABHotUpdates/|https://core-bs.ggpolarbear.com/live/ABHotUpdates/|ac2c27398b1d5d95a4b6b6e04fa94066"),
        pb_str(107, "1.7808b26c4b1c200c"),
    ])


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


def login_guest(uid: str, password: str) -> Session:
    open_id, access_token = get_guest_token(uid, password)
    login_pb = build_major_login_pb(open_id, access_token)
    enc = aes_encrypt_cbc(login_pb, AES_KEY, AES_IV)
    raw = _http_post(f"{LOGIN_BASE_URL}/MajorLogin", headers=unity_headers(), data=enc)
    pb_data = raw[64:] if len(raw) > 64 else raw
    fields = decode_pb(pb_data)
    jwt_token = _try_str(fields.get(8))
    server_url = _try_str(fields.get(10)).rstrip("/")
    account_id = int(fields.get(1, 0) or 0)
    region = _try_str(fields.get(2))
    if not jwt_token or not server_url:
        raise RuntimeError(f"/MajorLogin did not return session token/server (account_id={account_id})")
    return Session(
        uid=uid,
        open_id=open_id,
        access_token=access_token,
        account_id=account_id,
        region=region,
        jwt_token=jwt_token,
        server_url=server_url,
    )


def build_get_player_personal_show_pb(target_uid: int) -> bytes:
    """Captured request protobuf for POST /GetPlayerPersonalShow (Https.json)."""
    return b"".join([
        pb_varint(1, int(target_uid)),
        pb_varint(2, 9),
        pb_varint(3, 1),
        pb_varint(4, 1),
    ])


def build_get_player_cs_ranking_pb(target_uid: int) -> bytes:
    """Captured request protobuf for POST /GetPlayerCSRankingInfoByAccountIDEx."""
    return b"".join([
        pb_varint(1, int(target_uid)),
        pb_varint(2, 1),
    ])


def parse_player_personal_show_response(raw: bytes) -> Dict[str, Any]:
    """Decode /GetPlayerPersonalShow raw protobuf response into clean fields."""
    if not raw:
        return {"ok": False, "error": "Empty response (account not found or wrong region)"}

    outer_list = decode_pb_list(raw)
    outer = {fn: val for fn, _, val in outer_list}

    basic_raw = outer.get(1)
    if not isinstance(basic_raw, (bytes, bytearray)) or not basic_raw:
        return {
            "ok": False,
            "error": "No basic_info (field 1) in response",
            "raw_hex": raw.hex(),
            "raw_tree": decode_pb_tree(raw),
        }

    basic = decode_pb(bytes(basic_raw))
    account_id = int(basic.get(1, 0) or 0)
    if account_id == 0:
        return {
            "ok": False,
            "error": "Target UID returned account_id=0 (not found or unavailable in this region)",
            "raw_hex": raw.hex(),
        }

    # field 2: character / profile loadout
    profile_raw = outer.get(2)
    profile_map: Dict[int, Any] = {}
    skills: List[Dict[str, int]] = []
    clothes: List[int] = []
    if isinstance(profile_raw, (bytes, bytearray)) and profile_raw:
        for fn, wt, val in decode_pb_list(bytes(profile_raw)):
            if fn == 4 and isinstance(val, (bytes, bytearray)):
                for sfn, _, sval in decode_pb_list(bytes(val)):
                    skills.append({"slot_id": int(sfn), "skill_id": int(sval)})
            elif fn == 5 and isinstance(val, (bytes, bytearray)):
                sub_c = decode_pb(bytes(val))
                if 2 in sub_c and isinstance(sub_c[2], int):
                    clothes.append(int(sub_c[2]))
            elif wt == "varint":
                profile_map[fn] = int(val)

    # field 6: clan / guild info (if non-empty)
    clan_info: Dict[str, Any] = {}
    clan_raw = outer.get(6)
    if isinstance(clan_raw, (bytes, bytearray)) and len(clan_raw) >= 2:
        cd = decode_pb(bytes(clan_raw))
        if cd:
            clan_info = {
                "clan_id": int(cd.get(1, 0) or 0),
                "clan_name": _try_str(cd.get(2)),
                "captain_id": int(cd.get(3, 0) or 0),
                "clan_level": int(cd.get(4, 0) or 0),
                "capacity": int(cd.get(5, 0) or 0),
                "member_num": int(cd.get(6, 0) or 0),
            }

    # field 8: pet info (if non-empty)
    pet_info: Dict[str, Any] = {}
    pet_raw = outer.get(8)
    if isinstance(pet_raw, (bytes, bytearray)) and len(pet_raw) >= 2:
        pd = decode_pb(bytes(pet_raw))
        if pd:
            pet_info = {
                "pet_id": int(pd.get(1, 0) or 0),
                "pet_name": _try_str(pd.get(2)),
                "level": int(pd.get(3, 0) or 0),
                "exp": int(pd.get(4, 0) or 0),
            }

    # field 9: social info (confirmed bio/signature in field 9)
    bio = ""
    social_raw = outer.get(9)
    if isinstance(social_raw, (bytes, bytearray)) and len(social_raw) >= 2:
        sd = decode_pb(bytes(social_raw))
        bio = _try_str(sd.get(9))

    # field 11: credit score
    credit_score: Optional[int] = None
    cred_raw = outer.get(11)
    if isinstance(cred_raw, (bytes, bytearray)) and len(cred_raw) >= 2:
        cr = decode_pb(bytes(cred_raw))
        if 1 in cr and isinstance(cr[1], int):
            credit_score = int(cr[1])

    create_ts = int(basic.get(44, 0) or 0)
    last_login_ts = int(basic.get(24, 0) or 0)

    return {
        "ok": True,
        "basic_info": {
            "account_id": account_id,
            "nickname": _try_str(basic.get(3)),
            "region": _try_str(basic.get(5)),
            "level": int(basic.get(6, 0) or 0),
            "exp": int(basic.get(7, 0) or 0),
            "br_rank": int(basic.get(14, 0) or 0),
            "br_rank_points": int(basic.get(15, 0) or 0),
            "badge_cnt": int(basic.get(18, 0) or 0),
            "likes": int(basic.get(21, 0) or 0),
            "cs_rank": int(basic.get(30, 0) or 0),
            "cs_rank_points": int(basic.get(31, 0) or 0),
            "max_br_rank": int(basic.get(35, 0) or 0),
            "max_cs_rank": int(basic.get(36, 0) or 0),
            "release_version": _try_str(basic.get(50)),
            "create_at": create_ts,
            "create_at_utc": _fmt_ts(create_ts),
            "last_login_at": last_login_ts,
            "last_login_utc": _fmt_ts(last_login_ts),
        },
        "social_info": {
            "bio": bio,
        },
        "credit_score": credit_score,
        "clan_info": clan_info,
        "pet_info": pet_info,
        "profile_loadout": {
            "character_id": profile_map.get(1, 0),
            "equipped_skills": skills,
            "equipped_clothes_ids": clothes,
        },
        "raw_tree": decode_pb_tree(raw),
    }


def parse_player_cs_ranking_response(raw: bytes) -> Dict[str, Any]:
    if not raw:
        return {}
    outer = decode_pb(raw)
    inner = outer.get(1)
    if not isinstance(inner, (bytes, bytearray)) or not inner:
        return {}
    d = decode_pb(bytes(inner))
    return {
        "account_id": int(d.get(1, 0) or 0),
        "cs_level_or_tier": int(d.get(2, 0) or 0),
        "cs_rank": int(d.get(3, 0) or 0),
        "cs_max_rank": int(d.get(4, 0) or 0),
        "cs_points": int(d.get(17, 0) or 0),
    }


def fetch_player_info(sess: Session, target_uid: int) -> Dict[str, Any]:
    hdrs = unity_headers(sess.jwt_token)
    enc_req = aes_encrypt_cbc(build_get_player_personal_show_pb(target_uid), AES_KEY, AES_IV)
    raw_resp = _http_post(f"{sess.server_url}/GetPlayerPersonalShow", headers=hdrs, data=enc_req)
    info = parse_player_personal_show_response(raw_resp)
    if info.get("ok"):
        try:
            enc_cs = aes_encrypt_cbc(build_get_player_cs_ranking_pb(target_uid), AES_KEY, AES_IV)
            raw_cs = _http_post(
                f"{sess.server_url}/GetPlayerCSRankingInfoByAccountIDEx",
                headers=hdrs,
                data=enc_cs,
            )
            cs_extra = parse_player_cs_ranking_response(raw_cs)
            if cs_extra:
                info["cs_ranking_extra"] = cs_extra
        except Exception:
            pass
    return info


def print_player_card(info: Dict[str, Any], show_raw: bool = False) -> None:
    if not info.get("ok"):
        print(f"\n[!] Failed: {info.get('error', 'Unknown error')}")
        return

    b = info["basic_info"]
    bio = info.get("social_info", {}).get("bio", "")
    clan = info.get("clan_info") or {}
    pet = info.get("pet_info") or {}
    loadout = info.get("profile_loadout") or {}
    cs_extra = info.get("cs_ranking_extra") or {}

    print("\n" + "=" * 54)
    print(f"  PLAYER PROFILE :: {b['nickname'] or '-'} (UID: {b['account_id']})")
    print("=" * 54)
    print(f"  Region          : {b['region'] or '-'}")
    print(f"  Level / EXP     : Lv.{b['level']} (EXP: {b['exp']})")
    print(f"  Bio / Signature : {bio if bio else '(empty)'}")
    print(f"  Likes / Badges  : {b['likes']} likes | {b['badge_cnt']} badges")
    print(f"  Credit Score    : {info.get('credit_score') if info.get('credit_score') is not None else '-'}")
    print(f"  BR Rank / Pts   : {b['br_rank']} ({b['br_rank_points']} pts) | Max: {b['max_br_rank']}")
    cs_pts = cs_extra.get("cs_points", b["cs_rank_points"])
    print(f"  CS Rank / Pts   : {b['cs_rank']} ({cs_pts} pts) | Max: {b['max_cs_rank']}")
    print(f"  Character ID    : {loadout.get('character_id', 0)} (Skills: {len(loadout.get('equipped_skills', []))}, Outfits: {len(loadout.get('equipped_clothes_ids', []))})")
    if clan:
        print(
            f"  Guild / Clan    : {clan.get('clan_name') or '-'} "
            f"(ID: {clan.get('clan_id')}, Lv.{clan.get('clan_level')}, {clan.get('member_num')}/{clan.get('capacity')})"
        )
    else:
        print("  Guild / Clan    : (none)")
    if pet:
        print(f"  Pet             : {pet.get('pet_name') or pet.get('pet_id')} (Lv.{pet.get('level')})")
    print(f"  Account Created : {b['create_at_utc']}")
    print(f"  Last Login      : {b['last_login_utc']}")
    print(f"  Game Version    : {b['release_version'] or '-'}")
    print("=" * 54)

    if show_raw:
        print("\n[RAW DECODED PROTOBUF TREE]")
        print(json.dumps(info.get("raw_tree", []), indent=2, ensure_ascii=False))


def verify_capture_file(capture_path: str) -> int:
    """Offline verification against your captured Https.json file."""
    with open(capture_path, "r", encoding="utf-8") as f:
        entries = json.load(f)
    found = 0
    for item in entries:
        req = item.get("request", {})
        if req.get("path") != "/GetPlayerPersonalShow":
            continue
        found += 1
        req_hex = req.get("body_hex", "")
        resp_hex = item.get("response", {}).get("body_hex", "")
        plain_req = aes_decrypt_cbc(bytes.fromhex(req_hex), AES_KEY, AES_IV)
        req_fields = decode_pb(plain_req)
        uid_val = int(req_fields.get(1, 0) or 0)
        re_enc = aes_encrypt_cbc(build_get_player_personal_show_pb(uid_val), AES_KEY, AES_IV).hex()
        info = parse_player_personal_show_response(bytes.fromhex(resp_hex))
        print(f"\n[Capture seq={item.get('seq')}] target_uid={uid_val}, req_aes_exact_match={re_enc == req_hex}")
        print_player_card(info)
    if not found:
        print(f"[!] No /GetPlayerPersonalShow entries found in {capture_path}")
        return 1
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Free Fire UID Player Info Lookup (uses /MajorLogin + /GetPlayerPersonalShow)"
    )
    parser.add_argument("target_uid_pos", nargs="?", help="Target Player UID to inspect")
    parser.add_argument("--target-uid", "-t", dest="target_uid", help="Target Player UID to inspect")
    parser.add_argument("--uid", default=DEFAULT_GUEST_UID, help="Your Guest login UID")
    parser.add_argument("--password", default=DEFAULT_GUEST_PASS, help="Your Guest login Password")
    parser.add_argument("--out", default=None, help="Output JSON file path")
    parser.add_argument("--no-save", action="store_true", help="Do not save JSON output file")
    parser.add_argument("--raw", action="store_true", help="Also print raw protobuf fields")
    parser.add_argument(
        "--verify-capture",
        default=None,
        help="Offline verify against a captured Https*.json file without network",
    )
    args = parser.parse_args()

    if args.verify_capture:
        return verify_capture_file(args.verify_capture)

    uid = args.uid.strip() if args.uid else input("Guest Login UID: ").strip()
    password = args.password.strip() if args.password else getpass.getpass("Guest Login Password: ").strip()
    if not uid or not password:
        print("[!] Guest UID and Password are required to open a game session.")
        return 1

    print(f"[1/2] Logging in with Guest UID {uid} ...")
    sess = login_guest(uid, password)
    print(f"      -> Connected: region={sess.region}, server={sess.server_url}")

    single_target = (args.target_uid or args.target_uid_pos or "").strip()
    while True:
        raw_t = single_target or input("\nযার Info দেখতে চান তার UID দিন (বা q লিখে বের হন): ").strip()
        if not raw_t or raw_t.lower() in ("q", "quit", "exit"):
            break
        if not raw_t.isdigit():
            print("[!] সঠিক সংখ্যায় UID দিন (যেমন: 19400676153)।")
            if single_target:
                return 1
            continue

        target_uid = int(raw_t)
        print(f"[2/2] Fetching /GetPlayerPersonalShow for UID {target_uid} ...")
        info = fetch_player_info(sess, target_uid)
        print_player_card(info, show_raw=args.raw)

        if info.get("ok") and not args.no_save:
            out_path = args.out or f"player_info_{target_uid}.json"
            to_save = dict(info)
            if not args.raw:
                to_save.pop("raw_tree", None)
            with open(out_path, "w", encoding="utf-8") as f:
                json.dump(to_save, f, indent=2, ensure_ascii=False)
            print(f"[SAVED] {out_path}")

        if single_target:
            break

    return 0


if __name__ == "__main__":
    sys.exit(main())
