#!/usr/bin/env python3
"""Free Fire OB55 — Avatar / Loadout / Inbox / Rewards Account Manager (Standalone)

Built directly from your captured Https.json endpoints (session_20261212_153756):
  - Auth        : Garena Guest OAuth -> /MajorLogin (AES-128-CBC protobuf)
  - Overview    : /GetPlayerPersonalShow, /GetCreditScoreInfo, /GetProfiles
  - Inbox       : /GetMailList
  - Friends     : /GetFriend, /GetFriendRequestList, /GetLikedRecord, /GetVisitors
  - Customize   : /ChooseHeadPic (Avatar ID), /SelectPresetLoadout (Char + Skills),
                  /UpdateSocialBasicInfo (Bio / Signature)
  - Claim       : /ClaimFreshSigninRewards, /ClaimSpark, /ClaimAvatarProficiencyAward

Runs standalone in Termux / Linux / Windows / macOS using Python 3.
Supports both interactive menu (`python ff_account_manager.py`) and CLI flags.
"""

from __future__ import annotations

import argparse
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
DEFAULT_GUEST_UID = ""
DEFAULT_GUEST_PASS = ""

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


# ── Verified OB55 Character & Skill Names (captures + catalog) ───────────────
CHARACTER_NAMES: Dict[int, str] = {
    # Female (101xxxxxx)
    101000001: "Nulla (Eve)",
    101000005: "Olivia",
    101000006: "Kelly",
    101000007: "Nikita",
    101000008: "Misha",
    101000009: "Paloma",
    101000010: "Caroline",
    101000011: "Moco",
    101000012: "Laura",
    101000013: "A124",
    101000014: "Shani",
    101000015: "Kelly (Awakened)",
    101000016: "Notora",
    101000017: "Steffie",
    101000018: "Kapella",
    101000019: "Clu",
    101000020: "Dasha",
    101000021: "Snowelle",
    101000022: "Xayne",
    101000023: "Moco (Awakened)",
    101000024: "A-Patroa",
    101000025: "Iris",
    101000026: "Luna",
    101000027: "Sonia",
    101000028: "Suzy",
    # Male (102xxxxxx)
    102000004: "Primis (Adam)",
    102000005: "Andrew",
    102000006: "Ford",
    102000007: "Maxim",
    102000008: "Kla",
    102000009: "Miguel",
    102000010: "Antonio",
    102000011: "Wukong",
    102000012: "Hayato",
    102000013: "Rafael",
    102000014: "Joseph",
    102000015: "Alok",
    102000016: "Alvaro",
    102000017: "Jota",
    102000018: "Luqueta",
    102000019: "Wolfrahh",
    102000020: "Hayato (Awakened)",
    102000021: "Jai",
    102000022: "K",
    102000023: "Sverr",
    102000024: "Chrono",
    102000025: "Skyler",
    102000026: "Shirou",
    102000027: "Andrew (Awakened)",
    102000028: "Maro",
    102000029: "D-Bee",
    102000030: "Thiva",
    102000031: "Dimitri",
    102000032: "Leon",
    102000033: "Otho",
    102000034: "Nairi",
    102000035: "Thala",
    102000036: "Kenta",
    102000037: "Homer",
    102000038: "J.Biebs",
    102000039: "Tatsuya",
    102000040: "Santino",
    102000041: "Orion",
    102000042: "Alvaro (Awakened)",
    102000043: "Alok (Awakened)",
    102000044: "Ignis",
    102000045: "Ryden",
    102000046: "Kairos",
}

SKILL_NAMES: Dict[int, str] = {
    706: "Gluttony (Maxim)",
    4106: "Damage Delivered (Shirou)",
    4806: "Hacker's Eye (Moco)",
    5506: "Senses Shockwave (Homer)",
}


def get_character_name(char_id: int) -> str:
    if not char_id:
        return "-"
    return CHARACTER_NAMES.get(int(char_id), f"Char #{char_id}")


def format_character(char_id: int) -> str:
    if not char_id:
        return "-"
    name = CHARACTER_NAMES.get(int(char_id))
    return f"{name} ({char_id})" if name else f"Char #{char_id}"


def get_skill_name(skill_id: int) -> str:
    return SKILL_NAMES.get(int(skill_id), f"Skill #{skill_id}")


def format_skills(skills: List[int]) -> str:
    if not skills:
        return "(none)"
    parts = []
    for sk in skills:
        nm = SKILL_NAMES.get(int(sk))
        parts.append(f"{nm} [{sk}]" if nm else str(sk))
    return ", ".join(parts)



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
        raise RuntimeError("AES missing (`pip install pycryptodome` or `openssl`): " + proc.stderr.decode(errors="ignore"))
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
            fields.append((field_num, "fixed64", buf[idx : idx + 8]))
            idx += 8
        elif wire_type == 2:
            ln, idx = read_varint(buf, idx)
            fields.append((field_num, "bytes", buf[idx : idx + ln]))
            idx += ln
        elif wire_type == 5:
            fields.append((field_num, "fixed32", buf[idx : idx + 4]))
            idx += 4
        else:
            break
    return fields


def decode_pb(buf: bytes) -> Dict[int, Union[int, bytes]]:
    return {fn: val for fn, _, val in decode_pb_list(buf)}


def _pb_str(d: Dict[int, Union[int, bytes]], fn: int, default: str = "") -> str:
    val = d.get(fn)
    if isinstance(val, (bytes, bytearray)):
        return bytes(val).decode("utf-8", "replace")
    return default


def _pb_int(d: Dict[int, Union[int, bytes]], fn: int, default: int = 0) -> int:
    val = d.get(fn)
    if isinstance(val, int):
        return val
    return default


def _fmt_ts(ts: int) -> str:
    if not ts or ts <= 0:
        return "-"
    try:
        return datetime.fromtimestamp(ts, tz=timezone.utc).strftime("%Y-%m-%d %H:%M UTC")
    except Exception:
        return str(ts)


# ── Builders (byte-exact against Https.json captures) ─────────────────────────
def build_choose_head_pic_pb(avatar_id: int) -> bytes:
    return pb_varint(1, int(avatar_id))


def build_select_preset_loadout_pb(
    char_id: int,
    skills: Optional[List[int]] = None,
    preset_name: str = "PRESET 1",
    preset_slot: int = 1,
    switch_char: bool = True,
) -> bytes:
    """Build /SelectPresetLoadout payload (verified byte-exact against seq=130 & seq=136)."""
    skill_list = [int(s) for s in (skills if skills is not None else [706, 5506, 4806, 4106])][:4]
    if not skill_list:
        skill_list = [706]
    slot_indices = bytes(range(len(skill_list)))
    packed_skills = b"".join(encode_varint(s) for s in skill_list)

    f2_inner = b"".join(
        [
            pb_varint(1, int(char_id)),
            pb_bytes(2, slot_indices),
            pb_bytes(3, packed_skills),
            pb_bytes(4, b"\x00\x00\x00\x00"),
        ]
    )

    f6_nested = [
        pb_varint(1, int(preset_slot)),
        pb_varint(2, int(char_id)),
        pb_bytes(3, pb_varint(2, skill_list[0])),
    ]
    for slot_idx, sk_id in enumerate(skill_list[1:], start=1):
        f6_nested.append(pb_bytes(3, pb_varint(1, slot_idx) + pb_varint(2, sk_id)))
    f6_nested.append(pb_str(6, preset_name))

    parts: List[bytes] = []
    if switch_char:
        parts.append(pb_bytes(1, pb_varint(1, int(char_id))))
    parts.append(pb_bytes(2, f2_inner))
    parts.append(pb_bytes(6, pb_bytes(1, b"".join(f6_nested))))
    parts.append(pb_varint(11, 1))
    return b"".join(parts)


def build_update_bio_pb(bio: str) -> bytes:
    return b"".join(
        [
            pb_varint(2, 1),
            pb_str(8, bio),
            pb_varint(9, 1),
            pb_varint(11, 1),
        ]
    )


def build_get_mail_list_pb(lang: str = "en") -> bytes:
    return b"".join([pb_str(1, lang), pb_varint(2, 2), pb_varint(3, 1), pb_varint(4, 2)])


def build_get_friend_pb() -> bytes:
    return b"".join([pb_varint(1, 1), pb_varint(7, 1), pb_varint(9, 1)])


def build_claim_signin_pb(day: int = 1) -> bytes:
    return pb_varint(1, int(day))


def build_claim_avatar_proficiency_pb(char_id: int, tier: int = 1) -> bytes:
    return pb_varint(1, int(char_id)) + pb_varint(2, int(tier))


def build_personal_show_pb(uid: int) -> bytes:
    return b"".join([pb_varint(1, int(uid)), pb_varint(2, 9), pb_varint(3, 1), pb_varint(4, 1)])


# ── Parsers ───────────────────────────────────────────────────────────────────
def parse_profiles_response(raw: bytes) -> List[Dict[str, Any]]:
    profiles: List[Dict[str, Any]] = []
    for fn, wt, val in decode_pb_list(raw):
        if fn == 1 and wt == "bytes":
            pf = decode_pb(bytes(val))
            char_id = _pb_int(pf, 1)
            skills: List[int] = []
            for sfn, swt, sval in decode_pb_list(bytes(val)):
                if sfn == 5 and swt == "bytes":
                    sk_d = decode_pb(bytes(sval))
                    if _pb_int(sk_d, 2):
                        skills.append(_pb_int(sk_d, 2))
            profiles.append(
                {
                    "character_id": char_id,
                    "character_name": get_character_name(char_id),
                    "level": _pb_int(pf, 3),
                    "skills": skills,
                    "skill_names": [get_skill_name(s) for s in skills],
                    "is_selected": _pb_int(pf, 6) == 1,
                    "unlocked_at_utc": _fmt_ts(_pb_int(pf, 11)),
                }
            )
    return profiles


def parse_mail_list_response(raw: bytes) -> List[Dict[str, Any]]:
    mails: List[Dict[str, Any]] = []
    for fn, wt, val in decode_pb_list(raw):
        if fn == 1 and wt == "bytes":
            mf = decode_pb(bytes(val))
            mails.append(
                {
                    "mail_id": _pb_int(mf, 1),
                    "title": _pb_str(mf, 3),
                    "body": _pb_str(mf, 4),
                    "sender": _pb_str(mf, 5),
                    "sent_at_utc": _fmt_ts(_pb_int(mf, 6)),
                }
            )
    return mails


def parse_friend_list_response(raw: bytes) -> List[Dict[str, Any]]:
    friends: List[Dict[str, Any]] = []
    for fn, wt, val in decode_pb_list(raw):
        if fn == 1 and wt == "bytes":
            ff = decode_pb(bytes(val))
            friends.append(
                {
                    "account_id": _pb_int(ff, 1),
                    "nickname": _pb_str(ff, 3),
                    "region": _pb_str(ff, 6),
                    "level": _pb_int(ff, 9),
                    "avatar_id": _pb_int(ff, 22),
                    "banner_id": _pb_int(ff, 23),
                    "release_version": _pb_str(ff, 57),
                }
            )
    return friends


def parse_choose_head_pic_response(raw: bytes) -> Dict[str, Any]:
    if not raw:
        return {"ok": False, "avatar_id": 0}
    top = decode_pb(raw)
    inner = decode_pb(bytes(top[1])) if isinstance(top.get(1), (bytes, bytearray)) else {}
    return {
        "ok": _pb_int(inner, 6) > 0,
        "avatar_id": _pb_int(inner, 6),
    }


def parse_select_loadout_response(raw: bytes) -> Dict[str, Any]:
    if not raw:
        return {
            "ok": False,
            "status": 0,
            "raw_bytes": 0,
            "updated_profiles": [],
            "reason": "Empty server response (Character or Skill ID is probably not unlocked on this account).",
        }
    top = decode_pb(raw)
    status = _pb_int(top, 1)
    profiles: List[Dict[str, Any]] = []
    for fn, wt, val in decode_pb_list(raw):
        if fn in (2, 3) and wt == "bytes":
            profiles.extend(parse_profiles_response(bytes(val)))
    res: Dict[str, Any] = {
        "ok": status == 1,
        "status": status,
        "raw_bytes": len(raw),
        "updated_profiles": profiles,
    }
    if status != 1:
        res["reason"] = "Server rejected loadout switch (make sure the Character and all Skill IDs are unlocked on this account)."
    return res


def parse_claim_rewards_response(raw: bytes, kind: str) -> Dict[str, Any]:
    if not raw:
        return {"kind": kind, "ok": False, "rewards": []}
    rewards: List[Dict[str, int]] = []
    for fn, wt, val in decode_pb_list(raw):
        if wt == "bytes":
            sub_d = decode_pb(bytes(val))
            if kind == "signin" and fn == 2:
                if _pb_int(sub_d, 2):
                    rewards.append({"item_id": _pb_int(sub_d, 2), "count": _pb_int(sub_d, 3, 1)})
            elif kind == "proficiency" and fn == 1:
                if isinstance(sub_d.get(2), (bytes, bytearray)):
                    r = decode_pb(bytes(sub_d[2]))
                    rewards.append({"item_id": _pb_int(r, 1), "count": _pb_int(r, 2, 1)})
            elif kind == "spark" and fn == 12:
                for mfn, mwt, mval in decode_pb_list(bytes(val)):
                    if mfn == 2 and mwt == "bytes":
                        m = decode_pb(bytes(mval))
                        if _pb_int(m, 2):
                            rewards.append({"item_id": _pb_int(m, 2), "count": _pb_int(m, 3, 1)})
    return {
        "kind": kind,
        "ok": True,
        "rewards": rewards,
        "raw_bytes": len(raw),
    }


# ── HTTP Client ───────────────────────────────────────────────────────────────
@dataclass
class AuthSession:
    uid: str
    account_id: int
    jwt_token: str
    server_url: str
    region: str


class AccountManagerClient:
    def __init__(self) -> None:
        self.session: Optional[AuthSession] = None

    def _post(self, url: str, body: bytes, headers: Dict[str, str], timeout: int = 20) -> Tuple[int, bytes]:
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

    def _base_headers(self, token: Optional[str] = None) -> Dict[str, str]:
        return {
            "User-Agent": "UnityPlayer/2018.4.12f1 (UnityWebRequest/1.0, libcurl/8.5.0-DEV)",
            "Accept": "*/*",
            "Accept-Encoding": "deflate, gzip",
            "X-GA-SV": str(int(time.time())),
            "Authorization": f"Bearer {token}" if token else "Bearer ",
            "X-GA": "v1 1",
            "ReleaseVersion": RELEASE_VERSION,
            "Content-Type": "application/x-www-form-urlencoded",
            "X-Unity-Version": "2018.4.12f1",
        }

    def login(self, uid: str, password: str) -> AuthSession:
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
        st, raw_oauth = self._post(
            GARENA_GUEST_GRANT_URL,
            form,
            {
                "Content-Type": "application/x-www-form-urlencoded",
                "User-Agent": f"GarenaMSDK/4.0.19P8({DEVICE_MODEL} ;Android 15;en;{COUNTRY_CODE};)",
                "Accept-Encoding": "gzip",
            },
        )
        if st != 200:
            raise RuntimeError(f"Guest OAuth failed HTTP {st}: {raw_oauth[:200]!r}")
        oauth = json.loads(raw_oauth.decode("utf-8"))
        access_token = oauth["access_token"]
        open_id = oauth["open_id"]

        now_str = datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M:%S")
        major_pb = b"".join(
            [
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
            ]
        )
        st_m, raw_m = self._post(
            f"{LOGIN_BASE_URL}/MajorLogin",
            aes_encrypt_cbc(major_pb),
            self._base_headers(),
        )
        if st_m != 200 or not raw_m:
            raise RuntimeError(f"/MajorLogin failed HTTP {st_m}")
        pb_data = raw_m[64:] if len(raw_m) > 64 else raw_m
        f = decode_pb(pb_data)
        sess = AuthSession(
            uid=uid,
            account_id=_pb_int(f, 1),
            jwt_token=_pb_str(f, 8),
            server_url=_pb_str(f, 10).rstrip("/"),
            region=_pb_str(f, 2, "BD"),
        )
        if not sess.jwt_token or not sess.server_url:
            raise RuntimeError("/MajorLogin returned incomplete session")
        self.session = sess
        return sess

    def post_encrypted(self, path: str, pb_payload: bytes = b"") -> bytes:
        assert self.session is not None
        url = f"{self.session.server_url}{path}"
        st, raw = self._post(
            url,
            aes_encrypt_cbc(pb_payload),
            self._base_headers(self.session.jwt_token),
        )
        if st != 200:
            raise RuntimeError(f"POST {path} returned HTTP {st}: {raw[:160]!r}")
        return raw

    def get_summary(self) -> Dict[str, Any]:
        assert self.session is not None
        raw_show = self.post_encrypted("/GetPlayerPersonalShow", build_personal_show_pb(self.session.account_id))
        top = decode_pb(raw_show)
        b = decode_pb(bytes(top[1])) if isinstance(top.get(1), (bytes, bytearray)) else {}
        s = decode_pb(bytes(top[9])) if isinstance(top.get(9), (bytes, bytearray)) else {}
        prof = decode_pb(bytes(top[2])) if isinstance(top.get(2), (bytes, bytearray)) else {}

        raw_cs = self.post_encrypted("/GetCreditScoreInfo", b"")
        cs_d = decode_pb(raw_cs) if raw_cs else {}

        raw_profiles = self.post_encrypted("/GetProfiles", b"")
        profiles = parse_profiles_response(raw_profiles) if raw_profiles else []

        active_char_id = _pb_int(prof, 1)
        return {
            "account_id": self.session.account_id,
            "nickname": _pb_str(b, 3),
            "region": _pb_str(b, 5) or self.session.region,
            "level": _pb_int(b, 6),
            "exp": _pb_int(b, 7),
            "avatar_id": _pb_int(b, 12),
            "banner_id": _pb_int(b, 11),
            "likes": _pb_int(b, 21),
            "br_rank": _pb_int(b, 14),
            "cs_rank": _pb_int(b, 30),
            "bio": _pb_str(s, 9),
            "active_character_id": active_char_id,
            "active_character_name": get_character_name(active_char_id),
            "credit_score": _pb_int(cs_d, 2, 100) if cs_d else None,
            "unlocked_characters": len(profiles),
        }

    def get_inbox(self) -> List[Dict[str, Any]]:
        raw = self.post_encrypted("/GetMailList", build_get_mail_list_pb())
        return parse_mail_list_response(raw) if raw else []

    def get_friends(self) -> Dict[str, Any]:
        raw_f = self.post_encrypted("/GetFriend", build_get_friend_pb())
        raw_req = self.post_encrypted("/GetFriendRequestList", b"")
        raw_vis = self.post_encrypted("/GetVisitors", b"")
        return {
            "friends": parse_friend_list_response(raw_f) if raw_f else [],
            "friend_requests_bytes": len(raw_req),
            "visitors_bytes": len(raw_vis),
        }

    def get_profiles(self) -> Dict[str, Any]:
        raw_p = self.post_encrypted("/GetProfiles", b"")
        raw_prof = self.post_encrypted("/GetAvatarProficiencyInfos", b"")
        prof_ids = [
            _pb_int(decode_pb(bytes(val)), 1)
            for fn, wt, val in (decode_pb_list(raw_prof) if raw_prof else [])
            if fn == 1 and wt == "bytes"
        ]
        return {
            "profiles": parse_profiles_response(raw_p) if raw_p else [],
            "proficiency_char_ids": prof_ids,
        }

    def choose_avatar(self, avatar_id: int) -> Dict[str, Any]:
        raw = self.post_encrypted("/ChooseHeadPic", build_choose_head_pic_pb(avatar_id))
        return parse_choose_head_pic_response(raw)

    def select_loadout(
        self,
        char_id: int,
        skills: Optional[List[int]] = None,
        preset_name: str = "PRESET 1",
        preset_slot: int = 1,
    ) -> Dict[str, Any]:
        resolved_skills = skills
        if resolved_skills is None:
            try:
                profs = self.get_profiles().get("profiles", [])
                match = next((p for p in profs if p.get("character_id") == char_id), None)
                if match and match.get("skills"):
                    resolved_skills = [int(s) for s in match["skills"]]
            except Exception:
                resolved_skills = None
        pb = build_select_preset_loadout_pb(
            char_id=char_id,
            skills=resolved_skills,
            preset_name=preset_name,
            preset_slot=preset_slot,
            switch_char=True,
        )
        raw = self.post_encrypted("/SelectPresetLoadout", pb)
        res = parse_select_loadout_response(raw)
        res["character_id"] = char_id
        res["character_name"] = get_character_name(char_id)
        return res

    def update_bio(self, bio: str) -> Dict[str, Any]:
        raw = self.post_encrypted("/UpdateSocialBasicInfo", build_update_bio_pb(bio))
        return {"ok": True, "bio": bio, "raw_bytes": len(raw)}

    def claim_all_rewards(self, char_id: Optional[int] = None, signin_day: int = 1) -> Dict[str, Any]:
        results: Dict[str, Any] = {}
        try:
            raw_si = self.post_encrypted("/ClaimFreshSigninRewards", build_claim_signin_pb(signin_day))
            results["fresh_signin"] = parse_claim_rewards_response(raw_si, "signin")
        except Exception as exc:
            results["fresh_signin"] = {"ok": False, "error": str(exc)}

        try:
            raw_sp = self.post_encrypted("/ClaimSpark", b"")
            results["spark"] = parse_claim_rewards_response(raw_sp, "spark")
        except Exception as exc:
            results["spark"] = {"ok": False, "error": str(exc)}

        prof_claims: List[Dict[str, Any]] = []
        target_chars = [char_id] if char_id else []
        if not target_chars:
            try:
                pinfo = self.get_profiles()
                target_chars = pinfo.get("proficiency_char_ids") or [
                    p["character_id"] for p in pinfo.get("profiles", []) if p.get("character_id")
                ]
            except Exception:
                target_chars = []
        for cid in target_chars[:8]:
            try:
                raw_pr = self.post_encrypted(
                    "/ClaimAvatarProficiencyAward",
                    build_claim_avatar_proficiency_pb(cid, 1),
                )
                res = parse_claim_rewards_response(raw_pr, "proficiency")
                res["character_id"] = cid
                prof_claims.append(res)
            except Exception as exc:
                prof_claims.append({"character_id": cid, "ok": False, "error": str(exc)})
        results["avatar_proficiency"] = prof_claims
        return results


# ── Interactive Console UI ────────────────────────────────────────────────────
def resolve_character_input(raw_input: str, unlocked_profiles: List[Dict[str, Any]]) -> Optional[Dict[str, Any]]:
    """Resolve menu index ('1'), Character ID ('102000007'), or Name ('Maxim' / 'Homer')."""
    text = raw_input.strip()
    if not text:
        return None
    if text.isdigit():
        num = int(text)
        if 1 <= num <= len(unlocked_profiles):
            return unlocked_profiles[num - 1]
        for p in unlocked_profiles:
            if p.get("character_id") == num:
                return p
        return {"character_id": num, "character_name": get_character_name(num), "skills": []}

    q = text.lower()
    for p in unlocked_profiles:
        if q == p.get("character_name", "").lower():
            return p
    for p in unlocked_profiles:
        if q in p.get("character_name", "").lower():
            return p
    for cid, cname in CHARACTER_NAMES.items():
        if q == cname.lower() or q in cname.lower():
            return {"character_id": cid, "character_name": cname, "skills": []}
    return None


def print_unlocked_characters(profiles: List[Dict[str, Any]]) -> None:
    print(f"\n[CHARACTERS] {len(profiles)} unlocked:")
    for idx, c in enumerate(profiles, start=1):
        mark = " *ACTIVE*" if c.get("is_selected") else ""
        cname = format_character(int(c.get("character_id", 0)))
        sk_str = format_skills([int(s) for s in c.get("skills", [])])
        print(f"  [{idx}] {cname} | Lv.{c['level']} | Skills: {sk_str}{mark}")


def print_summary(summary: Dict[str, Any]) -> None:
    print("\n" + "=" * 54)
    print(f"  ACCOUNT :: {summary['nickname'] or '-'} (UID {summary['account_id']})")
    print("=" * 54)
    print(f"  Region / Level  : {summary['region']} | Lv.{summary['level']} (EXP {summary['exp']})")
    print(f"  Credit Score    : {summary['credit_score']}")
    print(f"  Bio / Signature : {summary['bio'] or '(empty)'}")
    print(f"  Avatar / Banner : HeadPic={summary['avatar_id']} | Banner={summary['banner_id']}")
    print(f"  Active Char     : {format_character(summary['active_character_id'])} (Unlocked: {summary['unlocked_characters']})")
    print(f"  Likes / Rank    : {summary['likes']} likes | BR={summary['br_rank']} | CS={summary['cs_rank']}")
    print("=" * 54)


def run_interactive(client: AccountManagerClient) -> None:
    while True:
        print(
            "\n--- Account Manager Menu ---\n"
            "  1. Account Summary & Credit Score\n"
            "  2. Mail Inbox (/GetMailList)\n"
            "  3. Friends & Visitors (/GetFriend)\n"
            "  4. Characters & Loadouts (/GetProfiles)\n"
            "  5. Change Avatar / HeadPic (/ChooseHeadPic)\n"
            "  6. Switch Character & Skills (/SelectPresetLoadout)\n"
            "  7. Update Bio (/UpdateSocialBasicInfo)\n"
            "  8. Claim Daily Sign-in / Spark / Proficiency Rewards\n"
            "  9. Export Full Account Snapshot (.json)\n"
            "  0. Exit"
        )
        choice = input("Select [0-9]: ").strip()
        try:
            if choice == "0" or choice.lower() in ("q", "exit"):
                break
            elif choice == "1":
                print_summary(client.get_summary())
            elif choice == "2":
                mails = client.get_inbox()
                print(f"\n[INBOX] {len(mails)} mail(s):")
                for m in mails:
                    preview = m["body"].replace("\n", " ")[:110]
                    print(f"  - [{m['mail_id']}] {m['title']} :: {preview}...")
            elif choice == "3":
                fr = client.get_friends()
                print(f"\n[FRIENDS] {len(fr['friends'])} entry/entries:")
                for item in fr["friends"]:
                    print(f"  - {item['nickname']} (UID {item['account_id']}, Lv.{item['level']}, {item['region']})")
            elif choice == "4":
                p = client.get_profiles()
                print_unlocked_characters(p["profiles"])
            elif choice == "5":
                raw_av = input("Enter Avatar / HeadPic ID (e.g. 902034026): ").strip()
                if raw_av.isdigit():
                    res = client.choose_avatar(int(raw_av))
                    print("  ->", res)
                else:
                    print("  [!] Numeric Avatar ID required.")
            elif choice == "6":
                p = client.get_profiles()
                unlocked = p["profiles"]
                print_unlocked_characters(unlocked)
                if not unlocked:
                    print("  [!] No unlocked characters returned by /GetProfiles.")
                    continue
                raw_ch = input("Pick Number [1-N], Character Name, or ID: ").strip()
                picked = resolve_character_input(raw_ch, unlocked)
                if not picked:
                    print("  [!] Character not found. Enter a list number (e.g. 1), Name (e.g. Maxim), or ID.")
                    continue
                char_id = int(picked["character_id"])
                if all(u.get("character_id") != char_id for u in unlocked):
                    print(f"  [!] Warning: {format_character(char_id)} is NOT in this account's unlocked list.")
                default_sk = [int(s) for s in (picked.get("skills") or [])]
                known_sk: List[int] = []
                for u in unlocked:
                    for s in u.get("skills", []):
                        if int(s) not in known_sk:
                            known_sk.append(int(s))
                if known_sk:
                    print(f"  Unlocked skills on this account: {format_skills(known_sk)}")
                default_txt = ",".join(str(s) for s in default_sk) if default_sk else "keep character default"
                raw_sk = input(f"Skill IDs comma-separated (blank = {default_txt}): ").strip()
                sk_list = [int(x) for x in raw_sk.split(",") if x.strip().isdigit()] if raw_sk else (default_sk or None)
                res = client.select_loadout(char_id, skills=sk_list)
                if res.get("ok"):
                    print(f"  [OK] Active character set to {format_character(char_id)}")
                    for up in res.get("updated_profiles", []):
                        print(f"       -> {format_character(up['character_id'])} | Skills: {format_skills(up['skills'])}")
                else:
                    print(f"  [FAILED] {res.get('reason', 'Server rejected loadout switch.')}")
                    print("  -> Details:", res)
            elif choice == "7":
                new_bio = input("New Bio text: ").strip()
                if new_bio:
                    print("  ->", client.update_bio(new_bio))
            elif choice == "8":
                res = client.claim_all_rewards()
                print(json.dumps(res, indent=2, ensure_ascii=False))
            elif choice == "9":
                snap = {
                    "summary": client.get_summary(),
                    "inbox": client.get_inbox(),
                    "friends": client.get_friends(),
                    "profiles": client.get_profiles(),
                }
                fname = f"account_snapshot_{client.session.account_id}.json"  # type: ignore
                with open(fname, "w", encoding="utf-8") as f:
                    json.dump(snap, f, indent=2, ensure_ascii=False)
                print(f"  [SAVED] {fname}")
        except Exception as exc:
            print(f"  [ERROR] {exc}")


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Free Fire OB55 — Avatar / Loadout / Inbox / Rewards Account Manager"
    )
    parser.add_argument("--uid", default=None, help="Guest UID (prompted if omitted)")
    parser.add_argument("--password", default=None, help="Guest Password (prompted securely if omitted)")
    parser.add_argument("--summary", action="store_true", help="Print account summary & credit score")
    parser.add_argument("--inbox", action="store_true", help="Print mail inbox")
    parser.add_argument("--friends", action="store_true", help="Print friend list")
    parser.add_argument("--profiles", action="store_true", help="Print unlocked characters & loadouts")
    parser.add_argument("--avatar", type=int, default=None, help="Set Avatar / HeadPic ID (/ChooseHeadPic)")
    parser.add_argument("--char", default=None, help="Switch Character ID or Name (/SelectPresetLoadout)")
    parser.add_argument("--skills", default=None, help="Comma-separated skill IDs (used with --char)")
    parser.add_argument("--bio", default=None, help="Update account Bio (/UpdateSocialBasicInfo)")
    parser.add_argument("--claim-all", action="store_true", help="Claim fresh signin, spark & proficiency awards")
    parser.add_argument("--out", default=None, help="Save JSON results")
    args = parser.parse_args()

    uid = (args.uid if args.uid is not None else input("Enter your Guest UID: ")).strip()
    password = (args.password if args.password is not None else getpass.getpass("Enter your Guest Password (hidden): ")).strip()
    if not uid or not password:
        print("[!] UID and Password are required.")
        return 1

    client = AccountManagerClient()
    print(f"[1/2] Logging in Guest UID {uid} ...")
    sess = client.login(uid, password)
    print(f"      -> account_id={sess.account_id}, region={sess.region}, server={sess.server_url}")

    any_cli = any(
        [
            args.summary,
            args.inbox,
            args.friends,
            args.profiles,
            args.avatar is not None,
            args.char is not None,
            args.bio is not None,
            args.claim_all,
        ]
    )

    if not any_cli:
        run_interactive(client)
        return 0

    cli_char_id: Optional[int] = None
    if args.char is not None:
        resolved = resolve_character_input(args.char, client.get_profiles().get("profiles", []))
        if not resolved:
            print(f"[!] Unknown character: {args.char}")
            return 1
        cli_char_id = int(resolved["character_id"])

    results: Dict[str, Any] = {"account_id": sess.account_id, "region": sess.region}
    if args.summary:
        s = client.get_summary()
        results["summary"] = s
        print_summary(s)
    if args.inbox:
        mails = client.get_inbox()
        results["inbox"] = mails
        print(f"\n[INBOX] {len(mails)} mail(s):")
        for m in mails:
            print(f"  - [{m['mail_id']}] {m['title']}")
    if args.friends:
        fr = client.get_friends()
        results["friends"] = fr
        print(f"\n[FRIENDS] {len(fr['friends'])} entry/entries")
    if args.profiles:
        pr = client.get_profiles()
        results["profiles"] = pr
        print_unlocked_characters(pr["profiles"])
    if args.avatar is not None:
        res = client.choose_avatar(args.avatar)
        results["choose_avatar"] = res
        print(f"[AVATAR] {res}")
    if cli_char_id is not None:
        sk = [int(x) for x in args.skills.split(",") if x.strip().isdigit()] if args.skills else None
        res = client.select_loadout(cli_char_id, skills=sk)
        results["select_loadout"] = res
        print(f"[LOADOUT] {res}")
    if args.bio is not None:
        res = client.update_bio(args.bio)
        results["update_bio"] = res
        print(f"[BIO] {res}")
    if args.claim_all:
        res = client.claim_all_rewards(char_id=cli_char_id)
        results["claim_rewards"] = res
        print("[CLAIMS]", json.dumps(res, indent=2, ensure_ascii=False))

    if args.out:
        with open(args.out, "w", encoding="utf-8") as f:
            json.dump(results, f, indent=2, ensure_ascii=False)
        print(f"[SAVED] {args.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
