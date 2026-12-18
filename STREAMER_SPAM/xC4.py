# xC4.py — AGS COMMUNITY Packet Layer (Full Fixed Version)
import time, requests, json, urllib3, base64, datetime, re, socket, threading, random, os, sys, asyncio
from protobuf_decoder.protobuf_decoder import Parser
from Crypto.Cipher import AES
from Crypto.Util.Padding import pad, unpad
from datetime import datetime

urllib3.disable_warnings(urllib3.exceptions.InsecureRequestWarning)

# ============================================================
# KEYS
# ============================================================
Key = bytes([89, 103, 38, 116, 99, 37, 68, 69, 117, 104, 54, 37, 90, 99, 94, 56])
Iv  = bytes([54, 111, 121, 90, 68, 114, 50, 50, 69, 51, 121, 99, 104, 106, 77, 37])

SAFE_COLORS = ["[FF0000]","[00FF00]","[0000FF]","[FFFF00]","[FF00FF]","[00FFFF]",
               "[FFFFFF]","[FFA500]","[FFC0CB]","[ADD8E6]","[90EE90]","[DC143C]",
               "[00CED1]","[9400D3]","[FF1493]","[7CFC00]","[FF4500]","[DAA520]",
               "[00BFFF]","[00FF7F]","[4682B4]","[1E90FF]"]

def ArA_CoLor():
    return random.choice(["32CD32","00BFFF","00FA9A","90EE90","FF4500","FF6347",
                          "FF69B4","FF8C00","FFD700","FFDAB9","F0F0F0","F0E68C",
                          "A9A9A9","D2691E","CD853F","BC8F8F","6A5ACD","483D8B",
                          "4682B4","9370DB","C71585","FFA07A"])

def random_badge():
    return random.choice(["902000306","1200000004","901000194","827001005",
                          "827001006","203000543","203000348","827001008","902000308"])

def xBunnEr():
    return int(random.choice(['902000016','902000306','902000305','902000065',
                              '902000192','902000334','902000179','902000308',
                              '902045009','902038023','902048018','902039014']))

# ============================================================
# AUTH TOKEN CREATORS
# ============================================================
def create_auth_token_chat(account_id, jwt_token, timestamp, key, iv):
    try:
        K = bytes.fromhex(key) if isinstance(key, str) else key
        V = bytes.fromhex(iv)  if isinstance(iv,  str) else iv
        jwt_bytes = jwt_token.encode('utf-8')
        ct = AES.new(K, AES.MODE_CBC, V).encrypt(pad(jwt_bytes, AES.block_size))
        header = (bytes.fromhex('6d19') +
                  int(account_id).to_bytes(8, 'big') +
                  int(timestamp).to_bytes(4, 'big') +
                  len(ct).to_bytes(4, 'big'))
        return (header + ct).hex()
    except Exception as e:
        print(f"❌ CHAT AUTH ERROR: {e}")
        return None

def create_auth_token_online(account_uid, token, kts, key, iv):
    try:
        K = bytes.fromhex(key) if isinstance(key, str) else key
        V = bytes.fromhex(iv)  if isinstance(iv,  str) else iv
        enc_token = AES.new(K, AES.MODE_CBC, V).encrypt(pad(token.encode("utf-8"), 16))
        opcode    = bytes.fromhex("830c")
        full_pkt  = (opcode +
                     int(account_uid).to_bytes(8, byteorder="big") +
                     int(kts).to_bytes(4, byteorder="big") +
                     len(enc_token).to_bytes(8, byteorder="big") +
                     enc_token)
        return full_pkt.hex()
    except Exception as e:
        print(f"❌ ONLINE AUTH ERROR: {e}")
        return None

# ============================================================
# ASYNC PROTOBUF HELPERS
# ============================================================
async def EnC_Vr(N):
    if N < 0: return b''
    H = []
    while True:
        b = N & 0x7F; N >>= 7
        if N: b |= 0x80
        H.append(b)
        if not N: break
    return bytes(H)

async def CrEaTe_VarianT(fn, val):
    return await EnC_Vr((fn << 3) | 0) + await EnC_Vr(val)

async def CrEaTe_LenGTh(fn, val):
    ev = val.encode() if isinstance(val, str) else val
    return await EnC_Vr((fn << 3) | 2) + await EnC_Vr(len(ev)) + ev

async def CrEaTe_ProTo(fields):
    packet = bytearray()
    for f, v in fields.items():
        if isinstance(f, str):
            try: f = int(f)
            except: continue
        if isinstance(v, list):
            for item in v:
                if isinstance(item, dict):
                    nested = await CrEaTe_ProTo(item)
                    packet.extend(await CrEaTe_LenGTh(f, nested))
        elif isinstance(v, dict):
            nested = await CrEaTe_ProTo(v)
            packet.extend(await CrEaTe_LenGTh(f, nested))
        elif isinstance(v, bool):
            packet.extend(await CrEaTe_VarianT(f, int(v)))
        elif isinstance(v, int):
            packet.extend(await CrEaTe_VarianT(f, v))
        elif isinstance(v, (str, bytes)):
            packet.extend(await CrEaTe_LenGTh(f, v))
    return bytes(packet)

async def DecodE_HeX(H):
    F = str(hex(H))[2:]
    return "0" + F if len(F) == 1 else F

async def EnC_PacKeT(HeX, K, V):
    return AES.new(K, AES.MODE_CBC, V).encrypt(pad(bytes.fromhex(HeX), 16)).hex()

async def GeneRaTePk(Pk, N, K, V):
    PkEnc = await EnC_PacKeT(Pk, K, V)
    _ = await DecodE_HeX(len(PkEnc) // 2)
    if   len(_) == 2: HeadEr = N + "000000"
    elif len(_) == 3: HeadEr = N + "00000"
    elif len(_) == 4: HeadEr = N + "0000"
    elif len(_) == 5: HeadEr = N + "000"
    else:             HeadEr = N + "0000"
    return bytes.fromhex(HeadEr + _ + PkEnc)

def Fix_PackEt(parsed_results):
    rd = {}
    for r in parsed_results:
        fd = {'wire_type': r.wire_type}
        if r.wire_type in ["varint","string","bytes"]: fd['data'] = r.data
        elif r.wire_type == 'length_delimited': fd["data"] = Fix_PackEt(r.data.results)
        rd[r.field] = fd
    return rd

def DeCode_PackEt(input_text):
    try: return json.dumps(Fix_PackEt(Parser().parse(input_text)))
    except Exception: return None

# ============================================================
# 🏠 ROOM QUERY (0E15 - Action 1) — Room list request
# ============================================================
async def Mahir_Room_packet(key, iv):
    try:
        fields = {
            1: 1,
            2: {
                3: '',
                4: 1,
                6: 'en',
            },
        }
        proto_bytes = await CrEaTe_ProTo(fields)
        return await GeneRaTePk(proto_bytes.hex(), '0E15', key, iv)
    except Exception as e:
        print(f"❌ Mahir_Room_packet Error: {e}")
        return None

# ============================================================
# 🏠 ROOM PACKET TYPE 3 (Join as Player / Action 3)
# ============================================================
async def Mahir_Room_packet_type3(room_id, key, iv, password=None):
    try:
        fields = {
            1: 3,  # Action 3 (Join Room)
            2: {
                1: int(room_id),
                3: b'\x00',  
                4: 1,        
                5: 1,        
                6: 1,
                8: {1: 'IDC4', 2: 361, 3: 'ME'},
                9: bytes.fromhex("01090a0b1219202729"),
                10: 1,
                12: bytes.fromhex("ffffffffffffffffff01ffffffffffffffffff01"),
                13: 2,
                14: 1,
                16: 'en',    
                22: {1: 21},
                24: 1,
            },
        }
        # পাসওয়ার্ড বাদ দেওয়া হলো, শুধু আনলকড রুমের জন্য
        proto_bytes = await CrEaTe_ProTo(fields)
        return await GeneRaTePk(proto_bytes.hex(), '0E15', key, iv)
    except Exception as e:
        print(f"❌ Room Type 3 Error: {e}")
        return None
# ============================================================
# 🏠 ROOM PACKET TYPE 4 (Spectate / Action 4)
# ============================================================
async def Mahir_Room_packet_type4(room_id, key, iv):
    try:
        fields = {
            1: 4,
            2: {
                1: int(room_id),
                6: {1: 'IDC4', 2: 362, 3: 'ME'},
                7: bytes.fromhex("01090a0b1219202729"),
                8: 1,
                9: 'en',
                11: {1: 21},
            },
        }
        proto_bytes = await CrEaTe_ProTo(fields)
        return await GeneRaTePk(proto_bytes.hex(), '0E15', key, iv)
    except Exception as e:
        print(f"❌ Room Type 4 Error: {e}")
        return None

# ============================================================
# 💬 CHANNEL PACKET — Room Welcome Message (1215)
# ============================================================
async def Mahir_Channel_packet(room_id, message="hello", bot_uid=None,
                                bot_name="AGS COMMUNITY", key=None, iv=None):
    try:
        fields = {
            1: 1,
            2: {
                1: int(bot_uid) if bot_uid else 0,
                2: int(room_id) if room_id else 0,
                3: 3,
                4: str(message),
                5: int(time.time()),
                7: 6,
                9: {
                    1: str(bot_name),
                    4: 301,
                    13: '',
                    14: {1: int(bot_uid) if bot_uid else 0, 3: ''},
                    18: {1: int(bot_uid) if bot_uid else 0, 3: 1, 4: ''},
                },
                10: 'en',
                13: {2: 1, 3: 1},
                14: '',
            },
        }
        proto_bytes = await CrEaTe_ProTo(fields)
        return await GeneRaTePk(proto_bytes.hex(), '1215', key, iv)
    except Exception as e:
        print(f"❌ Channel Packet Error: {e}")
        return None

# ============================================================
# 🚪 EXIT PACKET — Room Exit (0E15) / Squad Exit (0515)
# ============================================================
async def exit_packet(uid, key, iv, exit_type=6):
    try:
        fields = {1: exit_type, 2: {1: int(uid)}}
        proto_data = await CrEaTe_ProTo(fields)
        proto_hex = proto_data.hex()

        if exit_type == 6:
            packet_type = '0E15'
        else:
            packet_type = '0515'

        return await GeneRaTePk(proto_hex, packet_type, key, iv)
    except Exception as e:
        print(f"Error in exit_packet: {e}")
        return None

# ============================================================
# CHAT PACKETS (legacy / squad)
# ============================================================
async def yasser_Chat(uid, code, K, I):
    fields = {1: 3, 2: {1: int(uid), 3: "fr", 4: str(code)}}
    return await GeneRaTePk((await CrEaTe_ProTo(fields)).hex(), '1215', K, I)

async def yasser_quitcaht(uid, K, I):
    fields = {1: 4, 2: {1: int(uid), 3: "fr"}}
    return await GeneRaTePk((await CrEaTe_ProTo(fields)).hex(), '1215', K, I)

async def Msg_Packet(msg, owner, bot, K, I):
    fields = {
        1: 1,
        2: {
            1: int(bot), 2: int(owner), 4: msg,
            5: int(time.time()),
            9: {
                1: "AGS COMMUNITY", 2: xBunnEr(), 3: int(random_badge()), 4: 330,
                5: int(random_badge()), 10: 1, 11: 1, 7: 2,
                13: {1: 2},
                14: {1: int(bot), 2: 8,
                    3: "\u0010\u0015\b\n\u000b\u0015\f\u000f\u0011\u0004\u0007\u0002\u0003\r\u000e\u0012\u0001\u0005\u0006"}
            },
            10: "fr", 13: {2: 1, 3: 1}, 14: {}
        }
    }
    return await GeneRaTePk((await CrEaTe_ProTo(fields)).hex(), '1215', K, I)

async def ChaT_sQ(T, N, U, sQ, K, V):
    fields = {1: N, 2: {1: int(U), 3: f"{T}", 4: str(sQ)}}
    return await GeneRaTePk((await CrEaTe_ProTo(fields)).hex(), '1215', K, V)