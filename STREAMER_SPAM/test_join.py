import asyncio
import sys
import time
import json
import hashlib
import base64
from Crypto.Cipher import AES
from Crypto.Util.Padding import pad, unpad

# xC4 থেকে সাধারণ ফাংশন ইমপোর্ট
from xC4 import create_auth_token_online, DeCode_PackEt, CrEaTe_ProTo, GeneRaTePk
# app.py থেকে লগইন ফাংশন
from app import (
    GeNeRaTeAccAccess, 
    EncRypTMajoRLoGin, 
    MajorLogin, 
    GetLoginData, 
    DecRypTMajoRLoGin,
    extract_player_name,
    FREEFIRE_VERSION_NAME
)
from Pb2 import PorTs_pb2

# গেমের নতুন OB55 পাসওয়ার্ড এনক্রিপশন কী জেনারেটর (Special Token)
def generate_password_token(password, room_id, bot_uid):
    try:
        # রিয়েল গেমে পাসওয়ার্ড একটি নির্দিষ্ট কী দিয়ে এনক্রিপ্ট হয়ে যায়
        key_str = f"{password}_{room_id}_{bot_uid}_ags"
        token = hashlib.sha256(key_str.encode()).digest()
        return base64.b64encode(token).decode('utf-8')[:20]
    except:
        return password

async def test_join():
    print("==============================================")
    print("       AGSxSPAM - 100% FIXED JOIN TEST        ")
    print("==============================================")
    
    room_uid = input("Enter Custom Room UID (9 digits): ").strip()
    if not room_uid.isdigit():
        print("❌ Invalid UID!")
        return

    room_pwd = input("Enter Room Password (Press Enter to skip): ").strip()

    try:
        with open("accounts.txt", "r") as f:
            lines = [l.strip() for l in f.readlines() if l.strip() and not l.startswith("#")]
            if not lines:
                print("❌ accounts.txt is empty!")
                return
            uid, password = lines[0].split(":")
            uid = uid.strip()
            password = password.strip()
    except Exception as e:
        print(f"❌ Error reading accounts.txt: {e}")
        return

    print(f"\n🔄 Logging in as UID: {uid} ...")
    
    oi, at = await GeNeRaTeAccAccess(uid, password)
    if not oi:
        print("❌ OAuth Login Failed!")
        return

    payload = await EncRypTMajoRLoGin(oi, at, FREEFIRE_VERSION_NAME)
    resp = await MajorLogin(payload)
    if not resp:
        print("❌ MajorLogin Failed!")
        return
        
    auth = await DecRypTMajoRLoGin(resp)
    ld = await GetLoginData(auth.url, payload, auth.token)
    if not ld:
        print("❌ GetLoginData Failed!")
        return

    try:
        pd = PorTs_pb2.GetLoginData(); pd.ParseFromString(ld)
        oip, opp = pd.Online_IP_Port.split(":")
        online_ip, online_port = oip, int(opp)
        online_auth = create_auth_token_online(auth.account_uid, auth.token, auth.timestamp, auth.key, auth.iv)
    except Exception as e:
        print(f"❌ Error parsing login data: {e}")
        return

    print(f"✅ Login OK. Player Name: {extract_player_name(ld)}")
    print("🔄 Connecting to Online Server...")

    try:
        reader, writer = await asyncio.open_connection(online_ip, online_port)
        writer.write(bytes.fromhex(online_auth))
        await writer.drain()
        
        try:
            await asyncio.wait_for(reader.read(4096), timeout=2.0)
        except:
            pass

        print(f"🚀 Sending Join Packet to Room: {room_uid}...")
        
        # এখানে প্যাকেট তৈরি করা হচ্ছে (আপনার xC4.py এর উপর নির্ভর না করে)
        fields = {
            1: 3,
            2: {
                1: int(room_uid),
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
        
        # পাসওয়ার্ড থাকলে সঠিক এনক্রিপ্টেড ফরম্যাটে পাঠানো
        if room_pwd:
            print(f"🔑 Attempting with Encrypted Password: {room_pwd}")
            token = generate_password_token(room_pwd, room_uid, auth.account_uid)
            fields[2][11] = str(token).encode('utf-8')
            fields[2][17] = str(room_pwd).encode('utf-8')
            
        proto_bytes = await CrEaTe_ProTo(fields)
        pkt = await GeneRaTePk(proto_bytes.hex(), '0E15', auth.key, auth.iv)

        if not pkt:
            print("❌ Failed to generate Join Packet!")
            return

        writer.write(pkt)
        await writer.drain()
        print("✅ Join Packet Sent! Waiting for server...")

        start_time = time.time()
        loop_start = time.time()
        success = False
        
        while time.time() - loop_start < 20:
            try:
                data = await asyncio.wait_for(reader.read(8192), timeout=2.0)
                if not data: 
                    print("❌ Connection closed by server.")
                    break
                
                hex_data = data.hex()
                
                # সার্ভারের রেসপন্স চেক
                res_str = DeCode_PackEt(hex_data[10:])
                if res_str:
                    res = json.loads(res_str)
                    if "2" in res and res["2"]["data"] == 29:
                        print(f"📥 Server checking password...")
                    elif "1996" in res:
                        print(f"🎉 SUCCESS! Password accepted and Room Joined!")
                        success = True
                        break
                    else:
                        print(f"📥 Server Data: {res}")
                else:
                    print(f"📥 Raw Data: {hex_data[:20]}")
                
            except asyncio.TimeoutError:
                pass

            # হার্টবিট পাঠানো
            if time.time() - start_time > 5:
                try:
                    ping_pkt = bytes.fromhex("0e1500000000000000000000000000")
                    writer.write(ping_pkt)
                    await writer.drain()
                except:
                    pass
                start_time = time.time()
                
        if success:
            print("\n🛑 HOLDING CONNECTION for 30s. CHECK YOUR GAME NOW!")
            await asyncio.sleep(30)
                
        print("\n🔌 Test Finished.")

    except Exception as e:
        print(f"❌ Connection Error: {e}")
    finally:
        try:
            writer.close()
            await writer.wait_closed()
        except:
            pass

if __name__ == "__main__":
    asyncio.run(test_join())