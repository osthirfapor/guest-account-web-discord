#!/usr/bin/env python3
"""Free Fire OB55 — Bot Online + Instant Team Code + Auto Match Start + Live UDP Match Bot

Built directly from captured Https.json, Tcp_PaCket.json, and Udp_DeCoded_DaTa.json (OB55 / 1.132.21):
  1. Garena Guest OAuth -> /MajorLogin (AES-128-CBC protobuf) -> /GetLoginData
  2. TCP Lobby (:39699) handshake -> Immediate Squad Create (0x0519 sub=1) -> Team Code
  3. Waits for user to join via Team Code, then auto-starts SQUAD match (0x0519 sub=72 -> sub=9)
  4. On 0x0300 sub=5 (MATCH_FOUND), connects to Match UDP Server using OB55 RUDP + TEA-CBC + OICQ + Mask + CRC7,
     latches dynamic match entity slot_id & signed ZigZag (x, y, z) from S2C cmd=2001,
     and sends exact OB55 23-varint ZigZag C2S_MOVE (cmd=2001) at 10Hz + proper RUDP ACKs (opt 1/2/5).
"""

from __future__ import annotations

import argparse
import asyncio
import base64
import gzip
import hashlib
import json
import math
import os
import queue
import random
import select
import socket
import ssl
import struct
import subprocess
import sys
import threading
import time
import urllib.error
import urllib.parse
import urllib.request
import zlib
from dataclasses import dataclass
from datetime import datetime, timezone
from typing import Any, Callable, Dict, List, Optional, Tuple, Union

# ── সবকিছু ১ ফাইলেই (কোনো .env বা আলাদা ফাইল লাগবে না) ──────────────────────
# নিচের DEFAULT_DISCORD_BOT_TOKEN = "" এর ভেতরে আপনার Discord Bot Token বসিয়ে Run দিন।
DEFAULT_DISCORD_BOT_TOKEN = "MTQ5NjY1NDg3MTIyMTUwMjAyMg.GYeeO5.JjWgW6LU2RVpUOT0ENMudrGLnxFKzaTES48kyg"  # <-- আপনার Discord Bot Token এখানে "" এর ভেতরে বসান
DEFAULT_DISCORD_ADMIN_ID = "940166114896404541"   # <-- আপনার Discord User ID এখানে "" এর ভেতরে বসান (Developer Mode অন করে Copy User ID)
DEFAULT_DISCORD_CHANNEL_ID = "1582262845624549467" # <-- (ঐচ্ছিক) নির্দিষ্ট Server Channel ID; ফাঁকা রাখলে Admin-কে DM করবে
DEFAULT_GUEST_UID = ""
DEFAULT_GUEST_PASS = ""

AES_KEY = b"Yg&tc%DEuh6%Zc^8"
AES_IV = b"6oyZDr22E3ychjM%"

GARENA_GUEST_GRANT_V2_URLS = [
    "https://ffmconnect.live.gop.garenanow.com/api/v2/oauth/guest/token:grant",
    "https://100067.connect.garena.com/api/v2/oauth/guest/token:grant",
]
GARENA_GUEST_GRANT_URL = "https://100067.connect.garena.com/oauth/guest/token/grant"
GARENA_APP_ID = 100067
GARENA_CLIENT_ID = "100067"
GARENA_CLIENT_SECRET = (
    "2ee44819e9b4598845141067b281621874d0d5d7af9d8f7e00c1e54715b7d1e3"
)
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

OB55_CLIENT_RPT_465_HEX = (
    "6db490ebed29536c0501d5762b2a15956e432c1326d4c58c63fc341233c5e079"
    "820f6490b1b3fb30ecc6aa08bd2345e451d085b24b9390c2a55198e572c34c23"
    "457a6cf84fd677b4e927323db4e4fed13d8a6e1fe61925a2689638e7600f0c4b"
    "b3264007f0fa07299a4b4ff2ec967986abddcffcce8d264ec3c7369aeabe470f"
    "3bbf97282ada4f4c047cf23f568a90c1db228f1ad7727ff5b85597b6dda7765a"
    "12ee74298ed63859f99fd1d0d611b093dcf8684f2015723ce32894c0d86f433d"
    "fe07ae9162d88b7ad803e6cb0e3d623154aecce1cb7916792d4d991550803c34"
    "946855628a687a7f8bdcb180746e13d7db203415d3efba0bea7ba089f2e48a29"
    "d5d0815e1cc13c58576398d97c86487b6c325320aab684162fd939e1c831d9d5"
    "b6f7cc37e574b3842fc77ac0195ce8f5b3d57c1ad91d45f83d6cbda59a30a99a"
    "6b87f1e474e0a76c80d0314d56af9884226eac30697f73b96bf23e5c3b8b6345"
    "5ef823147bcb30fdd5aef1ea093791d0d223503fff8ccc44a0cb1031ae5a938d"
    "c8d285097c78f99863244de05ff59b40ba8a6f0f4fa78587126f0418e052a9f2"
    "d7babc6fa1505256c4c696982b6ef3fac8ab7bb71921f5aad016803c1c708d98"
    "b6011f1eef042e471ae68d330f1e3c109e"
)

OB55_CLIENT_RPT11_HEX = (
    "080b12c8080ac5087646096480afcf2f4366decfa96459203297a967a1eef531"
    "d3e4680538d19808d38c24e928bebbe4cbf26caf3d78d0cb6cc7b8dcb228ee86"
    "cb4044f0a3202bc5f358b69fe7ac41627f6de6c17a6bdcc57c794b453d0fb2b4"
    "16aec6d2ae607cbcab96aa4ea7bb25cfec0df242526850909a78e23bf4bf9deb"
    "f5b201d0d0d859b8f8c294be331bffc5791eca27e7a7ed83381f6c73fd444b0a"
    "da2157aff9ce66c4de9a52f90b965d36b721605bc2e0947d712a6cfcd3d5bcbf"
    "db38f2cbdb94a6014e785d35706e9dc94fdbf2ff2483e8b36132e8b0c7a936dd"
    "e597f3d2de7b18ec1a9070b9f21c540c079427d9b520fdec757d5c9d954d3fc5"
    "09220e9f0f23d6b0e1db548f974ebecc7e511229778f4e9341412b870b307f0d"
    "dd2a78de74546cf3817c16e6b8da7ae9c0fa3afd6fd8f8e5ce5a3ea66af63a03"
    "9561ecbe4a3b792abb08df11a2b85075b70afb9e033770321bc323a147eb6c77"
    "e7e9a6ab6187db46617b402da9408267a01ab4af40c0f3e312deb61854108c31"
    "c93bfc6425e1a06eb17afe84ddcefa6c7818660ad8a5ba3254530ca0c3383f01"
    "9c5567e938bf8a121f6e752eef3edf817f72f36022f29de049f9ba5d74795a22"
    "64a14b28a0301704bbea1b0201ab4131a924721ae20c52dc040774ae936d8ebf"
    "1a81cbe8ef364c6da20cc34abc77e6124c42a24e97d7ef6c7329c726f6038e48"
    "f8aff3efbb5b7bf9592048f57c5527379df9e42721d53837bc24a2c5d8e0ad7d"
    "15db06306dc8021e33dc059c5d5e3738311af9a86b0bae27878e3b682801e933"
    "11ef859334d2516c245e2d9ac2a87e9ff5594ec9d552c1d9629fead2b40182fa"
    "b5ca67b8419925710cf26d30e99b02667d1a532846e5e0da94b489063d8d8e9c"
    "658d5ede215a89830c87f3ab0c66f3112cc217265ddb2e0d1c851b365ef7d34e"
    "83bb54800c7d67aef80359f1b511bb3618cd5e7e0278313974bf5f2fc66e2369"
    "73bc805008bd8fed5a5ea78267021a8ae20d2d4b43cabf0a56476e2050974ae3"
    "bbe1be70b2762578bda31ab48d542803f072c62c4518672076d028ea4ef3cb94"
    "7b45a96b1b2976120fc724c7b10ab37098d1af6df46d25c0592913430ff78ae6"
    "8bd1c28893acad9ea86bafaf517f818ec092681def15f3899f9e05d4aa24c745"
    "02dac0d29949c047ce65ad3a910c4b68a4b8631fbb290f0320896297dd5199f6"
    "708a4b2f0531300a7bd3a280acf8662f20aaecc18dacaa54600bf7a5432e5d4"
    "9a8cbad0763b166454e0df096b31ff7298f0a3a10e2acd2a56b455dbba76124e"
    "ca8ba16e781bf52d0d11ea6fe8c3abe8856cc46a9abb2e614290dd87dc9d08bc"
    "14bd09bb420b021f69a0d2167d95efca69269c1897f10c83248ff7822c8bbcf4"
    "28d06e667cc134e9bebd4a7501869ad85332d177ed353462e1e101efd01e4ba2"
    "3626c68a71c06269269747f54139ed9950dff4da42ee2f94a21fc26e23e6878d"
    "6fd4c3a1e6706a636b22c326d0bc70ad69d5fd4a134b370c966b56384ed7216e"
    "94e6999d274f27a9bd46f255d07"
)
OB55_1D19_INIT_HEX = (
    "0801128a010a8401000000010084010a0009000000000000000100000005adf0"
    "028400682fffaf1eb603638effe81aeadfb5dc7061dca104b3aee22ee6fad08"
    "384dc1d561eace1ef0ef89603c8932c02e94ec7e276995c03344d496ca969791"
    "8baf5c005c07cb6b3544b0e80bdf87613cde2d00225ec02b13ad63d9d238e106"
    "552e62ba8c206d24826c0a138108401"
)
OB55_1D19_HELLO_HEX = (
    "080112260a22000000010022010a001300000000000000010000010c68656c6c6f2c20776f726c641022"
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
    {"name": "ob55_clean_minimal", "include_env": False},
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

OB55_SQUAD_ENV_HEX = (
    "0a80013038464241333342383531413142303930323033313830323232323230"
    "3030303030374130303032303037383030333036313241373935463133413043"
    "4335463436373632353134323230313034303666656137386131376361336361"
    "3466393661613034643737303030303030346630363036303430636361636661"
    "313664108f021ab9037f585f5c1a03014900065209550a015f0303050a08000c"
    "06070b5a5603015505515b070358580704160200487c5c434d401a0119021817"
    "08034f095f7c73065c6945637e796b404473635d78700f770b6c720078780e12"
    "05457b5e6b58745278497e607e7655587d74485e7d505b5b5b52586a450c1655"
    "5e5a4d1e607114754145014d6c54777b6e5363476d5a6158515003585f5a065c"
    "7c040571050570041100064f5b754d6066495d714b59695458097a674d120464"
    "7e476b4677766a041a0a4d4104611b52626116630b7546695b4752437a524019"
    "7f1e5c4947780c100b45767057775b4c41537855160b43746402794e404b7e53"
    "555602667c091a084f0e536744534048607b42797f5e6a0744427d676f437e61"
    "75537b600e1205014d7b437378426203540c015901714354775847656d604255"
    "686b5e0108100248711a025d6a610071451a065f055b6f0c53441e5c02731277"
    "186e090f12014f574d7e504473607300646a04466868750c6a46521a404b037e"
    "7476041a00014942760212505a4b77557d475864604b4346080e4a7f0646587b"
    "4e700e1a0c4e5e4340587c5f5f58784b5044581865735141507368451e0c676b"
    "430422047d5e5a5c300c3a091d72007b627973101d4208312e3133322e323148"
    "0350025ac905036262535136326d545a363343417456324b796f566c596f4879"
    "665843574b4977556d7244694e733444424f7057335377793065354e6a2b7761"
    "495a713731507a6c77347165534f37325779337032376635776271314a664867"
    "68657a5542596f3567764f7879785462535877685a684a4d6b4e30416b6f6a4e"
    "2b39594e4d524a6146736c514555496d496831616b78765470716b7758764636"
    "3355664c30733850715231306153694334777742794f372f3849424b70626a43"
    "6f395a652f6743752f6c3573512b71707767677252397a7979384247376d547a"
    "6734556a7033663341366a6c41444b426b6f646156732f63475931632f5a574c"
    "7253384c61425961622f645868426a594d36634350354e4c762b68656c61636d"
    "2b48457a6e4d4c7676316b304434526e4b4f666c37624c374648473438693366"
    "724b302b61396b66766a7346474c5148487378466758444b344e655559793771"
    "393666474e764d714d376d72465779473353393162696f797635537444424c57"
    "6b4369532f6b6334764346444c6a486c5855374f4b4857686379703662577853"
    "5a53376a586a4c334d2f4644687a795a694e58477871485268587650366d4641"
    "336f347330504d584350444b69776b32324b7a47683330757032503332703636"
    "49694c334e6b5270507131674c755a47704e4478436947537a4e75786d4e7944"
    "724666594134364b685167446248333346735964794667682b4e4a722f7a2f6b"
    "53446d4a364b636a744b4f32387a4232356c48453132384c6b4a396b78464854"
    "682f78414e6537327a2b68546934456b4b48516361564c5754524c7a39783349"
    "5a45712f6f616372304d465654515a4e586b45664148764e7939776248356a52"
    "58664e65495273793047546d344b784b6f4742726a5a5254352b327079533051"
    "5a5153497938664e6968316239765a3369416e68456268764564526f5946644e"
    "35616337683933794f353049535830"
)

OB55_MATCH_ENV_HEX = (
    "0a80013038464241333342383531413142303930323035324430333333333330"
    "3030303030414630303032303041443030363335373532373935463044343536"
    "4439413436373632353134323230313034306466656137386131376361336361"
    "3466393661613034643737303030303030346630653065303830636361636661"
    "31366410ad041ab9037f585f5c1a03014900065209550a015f0303050a08000c"
    "06070b5a5603015505515b070358580704160200487c5c434d401a0119021817"
    "08034f095f7c73065c6945637e796b404473635d78700f770b6c720078780e12"
    "05457b5e6b58745278497e607e7655587d74485e7d505b5b5b52586a450c1655"
    "5e5a4d1e607114754145014d6c54777b6e5363476d5a6158515003585f5a065c"
    "7c040571050570041100064f5b754d6066495d714b59695458097a674d120464"
    "7e476b4677766a041a0a4d4104611b52626116630b7546695b4752437a524019"
    "7f1e5c4947780c100b45767057775b4c41537855160b43746402794e404b7e53"
    "555602667c091a084f0e536744534048607b42797f5e6a0744427d676f437e61"
    "75537b600e1205014d7b437378426203540c015901714354775847656d604255"
    "686b5e0108100248711a025d6a610071451a065f055b6f0c53441e5c02731277"
    "186e090f12014f574d7e504473607300646a04466868750c6a46521a404b037e"
    "7476041a00014942760212505a4b77557d475864604b4346080e4a7f0646587b"
    "4e700e1a0c4e5e4340587c5f5f58784b5044581865735141507368451e0c676b"
    "430422047d5e5a5c300c3a091d72007b627973101d4208312e3133322e323148"
    "0350025acd05036262535136784e4f6f2b444e417456324b796f566c53526e4e"
    "48557a344c5a616d6b746576425772374a5a307364354a31454a316337774843"
    "3431336f4c6857304977466d6c372b6d4d4c73716b6a4b4752734868472f796b"
    "536a37443834654f2f6d6636776558506a4230506430476e3137635234325646"
    "58656f6f4c4d7275776a6e58484761576d506333664a3761696d394f37382b32"
    "5a4649742f306a6768466c2f634878506272505631584e6e64664c4b354c5533"
    "41517442527174564d564f6a64465968686c6d61426434664f66774d7857524c"
    "746652423475475253745834306c6d666541354164385a646c4f6b7059324c46"
    "5673314e705a34596e6a6269715039776679512f39496946564e46663235444a"
    "46724d4e6d41652b57383575504e71382f46723138596b3432436a7774704d63"
    "68774878517a555370524942475254684e2f48674b4f486c565762396e366f39"
    "62696635565a6564703054546975394f6e366177652f6a334c582f58624e556f"
    "4468704e3672306855766b66496f4c303164526e6a2b696c4c6f6c4d37674776"
    "62377156666f4270424f3939556d2f62542b483077636f372b77474131445563"
    "3975384e6f344d316467536a776c574e5230484a66476d46546150395546505a"
    "784363737532506c4470364737466a4b73544f544a4f53483650517263684b76"
    "4c56676636594e3772797070546c754151676b6a507a347a4e654b32565a7150"
    "6339786271436a48676e4e6c4c59514666704d76504351305172434676732b36"
    "4d552b6f794a537361525652515a54764a37784d367766514d726e376f703231"
    "74646c435a417349622b75446351385370416959746b67486c656e395151486a"
    "4a37386459584c6f686a4e387443674d72465a58584947626750646d316e3266"
    "5738454f6b2f50383779367159687762566b6253623039324772336331597241"
    "51335752394c7444683837516868502b413530"
)

OB55_MATCH_TAIL20_HEX = (
    "a201050803108a03a201050804108703a20105080510c001a20105081d10cc01"
    "a2010408161078a20105080e10af01a201020815"
)

MATCH_MODE_PRESETS: Dict[str, Tuple[int, int, int, str]] = {
    "br": (1, 15, 6, "Battle Royale (Bermuda)"),
    "classic": (1, 1, 2, "BR Classic"),
    "cs": (11, 43, 1, "Clash Squad"),
}

CRC7_TABLE = bytes([
    0, 9, 18, 27, 36, 45, 54, 63, 72, 65, 90, 83, 108, 101, 126, 119, 25, 16, 11, 2, 61, 52, 47, 38,
    81, 88, 67, 74, 117, 124, 103, 110, 50, 59, 32, 41, 22, 31, 4, 13, 122, 115, 104, 97, 94, 87, 76, 69,
    43, 34, 57, 48, 15, 6, 29, 20, 99, 106, 113, 120, 71, 78, 85, 92, 100, 109, 118, 127, 64, 73, 82, 91,
    44, 37, 62, 55, 8, 1, 26, 19, 125, 116, 111, 102, 89, 80, 75, 66, 53, 60, 39, 46, 17, 24, 3, 10,
    86, 95, 68, 77, 114, 123, 96, 105, 30, 23, 12, 5, 58, 51, 40, 33, 79, 70, 93, 84, 107, 98, 121, 112,
    7, 14, 21, 28, 35, 42, 49, 56, 65, 72, 83, 90, 101, 108, 119, 126, 9, 0, 27, 18, 45, 36, 63, 54,
    88, 81, 74, 67, 124, 117, 110, 103, 16, 25, 2, 11, 52, 61, 38, 47, 115, 122, 97, 104, 87, 94, 69, 76,
    59, 50, 41, 32, 31, 22, 13, 4, 106, 99, 120, 113, 78, 71, 92, 85, 34, 43, 48, 57, 6, 15, 20, 29,
    37, 44, 55, 62, 1, 8, 19, 26, 109, 100, 127, 118, 73, 64, 91, 82, 60, 53, 46, 39, 24, 17, 10, 3,
    116, 125, 102, 111, 80, 89, 66, 75, 23, 30, 5, 12, 51, 58, 33, 40, 95, 86, 77, 68, 123, 114, 105, 96,
    14, 7, 28, 21, 42, 35, 56, 49, 70, 79, 84, 93, 98, 107, 112, 121,
])
TEA_M, TEA_DELTA, TEA_ROUNDS = 0xFFFFFFFF, 0x9E3779B9, 16
UDP_FIELD_SIZES = {0: 1, 1: 2, 2: 2, 3: 1, 4: 2}
UDP_FIELD_NAMES = {0: "sendOption", 1: "cmd", 2: "orderId", 3: "flags", 4: "length"}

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
            "AES missing (`pip install pycryptodome` or `openssl`): "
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


def zz_enc(n: int) -> int:
    """Standard signed->unsigned Protobuf ZigZag encoding (even=positive, odd=negative)."""
    n = int(n)
    return (n << 1) if n >= 0 else ((-n) << 1) - 1


def zz_dec(u: int) -> int:
    """Standard unsigned->signed Protobuf ZigZag decoding."""
    u = int(u)
    return (u >> 1) ^ -(u & 1)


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


# ── Auth & Login ──────────────────────────────────────────────────────────────
@dataclass
class AuthSession:
    uid: str
    password: str
    access_token: str
    open_id: str
    account_id: int
    jwt_token: str
    server_url: str
    region: str
    session_blob_f22: bytes
    session_blob_f23: bytes
    lobby_tcp: str
    chat_tcp: str
    login_ts: int = 0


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


def guest_oauth_grant(uid: str, password: str) -> Dict[str, Any]:
    uid_val: Any = int(uid) if str(uid).isdigit() else str(uid)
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
    v2_hdrs = {
        "Content-Type": "application/json; charset=utf-8",
        "Accept": "application/json",
        "Accept-Encoding": "gzip",
        "User-Agent": f"GarenaMSDK/4.0.19P10(I2404 ;Android 15;en;{COUNTRY_CODE};)",
    }
    for url in GARENA_GUEST_GRANT_V2_URLS:
        st, raw_v2 = _http_post(url, v2_body, v2_hdrs)
        if st == 200 and raw_v2:
            try:
                parsed = json.loads(raw_v2.decode("utf-8"))
                inner = parsed.get("data") if isinstance(parsed.get("data"), dict) else parsed
                if isinstance(inner, dict) and inner.get("access_token") and inner.get("open_id"):
                    return inner
            except Exception:
                pass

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
    headers = {
        "Content-Type": "application/x-www-form-urlencoded",
        "User-Agent": f"GarenaMSDK/4.0.19P8({DEVICE_MODEL} ;Android 15;en;{COUNTRY_CODE};)",
        "Accept-Encoding": "gzip",
    }
    status, raw = _http_post(GARENA_GUEST_GRANT_URL, form, headers)
    if status != 200:
        raise RuntimeError(f"Guest OAuth HTTP {status}: {raw[:300]!r}")
    data = json.loads(raw.decode("utf-8"))
    if "access_token" not in data:
        raise RuntimeError(f"Guest OAuth failed: {data}")
    return data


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


def _load_cached_session(cache_path: str, uid: str, max_age_sec: float = 14400.0) -> Optional[AuthSession]:
    if not cache_path or not os.path.exists(cache_path):
        return None
    try:
        data = json.loads(open(cache_path, "r", encoding="utf-8").read())
        entry = data.get(uid) if isinstance(data, dict) else None
        if not isinstance(entry, dict):
            return None
        if (time.time() - float(entry.get("saved_at", 0))) > max_age_sec:
            return None
        f22 = bytes.fromhex(entry["f22_hex"])
        f23 = bytes.fromhex(entry["f23_hex"])
        jwt = str(entry["jwt_token"])
        server_url = str(entry["server_url"]).rstrip("/")
        open_id = str(entry["open_id"])
        access_token = str(entry["access_token"])
        account_id = int(entry["account_id"])
        region = str(entry.get("region") or "BD")
        login_ts = int(entry.get("login_ts") or time.time())
        if len(f22) != 16 or len(f23) != 16 or not jwt or not server_url:
            return None
        major_pb = build_major_login_pb(access_token, open_id, client_ts=int(time.time()))
        status_ld, raw_ld = _http_post(
            f"{server_url}/GetLoginData",
            aes_encrypt_cbc(major_pb),
            unity_headers(jwt),
        )
        if status_ld != 200 or not raw_ld:
            return None
        ld = decode_pb(raw_ld)
        lobby_tcp = _pb_str(ld, 14)
        chat_tcp = _pb_str(ld, 32) or _pb_str(ld, 15)
        if not lobby_tcp:
            return None
        return AuthSession(
            uid=uid,
            password=str(entry.get("password") or ""),
            access_token=access_token,
            open_id=open_id,
            account_id=account_id,
            jwt_token=jwt,
            server_url=server_url,
            region=region,
            session_blob_f22=f22,
            session_blob_f23=f23,
            lobby_tcp=lobby_tcp,
            chat_tcp=chat_tcp,
            login_ts=login_ts,
        )
    except Exception:
        return None


def _save_cached_session(cache_path: str, sess: AuthSession) -> None:
    if not cache_path:
        return
    try:
        store: Dict[str, Any] = {}
        if os.path.exists(cache_path):
            try:
                loaded = json.loads(open(cache_path, "r", encoding="utf-8").read())
                if isinstance(loaded, dict):
                    store = loaded
            except Exception:
                store = {}
        store[sess.uid] = {
            "account_id": sess.account_id,
            "region": sess.region,
            "server_url": sess.server_url,
            "jwt_token": sess.jwt_token,
            "access_token": sess.access_token,
            "open_id": sess.open_id,
            "f22_hex": sess.session_blob_f22.hex(),
            "f23_hex": sess.session_blob_f23.hex(),
            "login_ts": sess.login_ts,
            "saved_at": time.time(),
        }
        with open(cache_path, "w", encoding="utf-8") as cf:
            json.dump(store, cf, indent=2)
    except Exception:
        pass


def login_account(
    uid: str,
    password: str,
    cache_path: str = "team_login_cache.json",
    fresh_login: bool = False,
) -> AuthSession:
    if not fresh_login:
        cached = _load_cached_session(cache_path, uid)
        if cached is not None:
            cached.password = password
            return cached

    oauth = guest_oauth_grant(uid, password)
    access_token = oauth["access_token"]
    open_id = oauth["open_id"]
    client_ip = _detect_public_ip()

    last_err = ""
    status, raw = 0, b""
    major_pb = b""
    got_session = False

    for p_idx, prof in enumerate(MAJOR_LOGIN_PROFILES):
        major_pb = build_major_login_pb(
            access_token, open_id, client_ts=int(time.time()), profile=prof, client_ip=client_ip
        )
        enc_body = aes_encrypt_cbc(major_pb)
        for base_url in LOGIN_BASE_URLS:
            status, raw = _http_post(f"{base_url}/MajorLogin", enc_body, unity_headers())
            if status == 200 and raw:
                pb_try = decode_pb(raw[64:] if len(raw) > 64 else raw)
                if _pb_str(pb_try, 8):
                    got_session = True
                    break
                err_txt = _extract_major_login_error(raw)
                last_err = f"{base_url} [{prof['name']}]: {err_txt}"
                if "Protection Bypass" in err_txt:
                    break
            else:
                last_err = f"{base_url} HTTP {status}: {raw[:120]!r}"
        if got_session:
            break
        if p_idx < len(MAJOR_LOGIN_PROFILES) - 1:
            time.sleep(0.8)

    if not got_session:
        raise RuntimeError(
            f"/MajorLogin failed ({last_err}). "
            "Tip: wait 2-3 min if Garena rate-limited Protection Bypass on this UID/IP, or test another UID via --uid/--password."
        )

    pb_data = raw[64:] if len(raw) > 64 else raw
    f = decode_pb(pb_data)
    account_id = _pb_int(f, 1)
    region = _pb_str(f, 2, "BD")
    jwt_token = _pb_str(f, 8)
    server_url = _pb_str(f, 10).rstrip("/")
    login_ts = _pb_int(f, 21) or int(time.time())
    f22 = bytes(f[22]) if isinstance(f.get(22), (bytes, bytearray)) else b""
    f23 = bytes(f[23]) if isinstance(f.get(23), (bytes, bytearray)) else b""
    if not jwt_token or len(f22) != 16 or len(f23) != 16 or not server_url:
        raise RuntimeError(f"/MajorLogin missing keys/url (uid={account_id})")

    status_ld, raw_ld = _http_post(
        f"{server_url}/GetLoginData",
        aes_encrypt_cbc(major_pb),
        unity_headers(jwt_token),
    )
    if status_ld != 200 or not raw_ld:
        raise RuntimeError(f"/GetLoginData failed HTTP {status_ld}")
    ld = decode_pb(raw_ld)
    lobby_tcp = _pb_str(ld, 14)
    chat_tcp = _pb_str(ld, 32) or _pb_str(ld, 15)
    if not lobby_tcp:
        raise RuntimeError("/GetLoginData missing lobby_tcp (f14)")

    sess = AuthSession(
        uid=uid,
        password=password,
        access_token=access_token,
        open_id=open_id,
        account_id=account_id,
        jwt_token=jwt_token,
        server_url=server_url,
        region=region,
        session_blob_f22=f22,
        session_blob_f23=f23,
        lobby_tcp=lobby_tcp,
        chat_tcp=chat_tcp,
        login_ts=login_ts,
    )
    _save_cached_session(cache_path, sess)
    return sess


# ── TCP Framing, Auth, Squad, Match Start ────────────────────────────────────
def parse_host_port(addr: str) -> Tuple[str, int]:
    host, port_str = addr.rsplit(":", 1)
    return host.strip(), int(port_str.strip())


def build_c2s_frame(msg_id: int, payload: bytes, proto_flag: int = 0x19) -> bytes:
    return struct.pack(">BBI", msg_id & 0xFF, proto_flag & 0xFF, len(payload)) + payload


def build_encrypted_c2s_frame(msg_id: int, pb_payload: bytes, tcp_key: bytes, tcp_iv: bytes) -> bytes:
    ct = aes_encrypt_cbc(pb_payload, tcp_key, tcp_iv)
    return build_c2s_frame(msg_id, ct, proto_flag=0x19)


def build_auth_packet(
    account_id: int,
    jwt_token: str,
    tcp_key: bytes,
    tcp_iv: bytes,
    is_chat: bool = False,
    login_ts: Optional[int] = None,
    auth_cmd: Optional[int] = None,
) -> bytes:
    ts = int(login_ts if login_ts else time.time())
    enc_jwt = aes_encrypt_cbc(jwt_token.encode("utf-8"), tcp_key, tcp_iv)
    if is_chat:
        cmd = 0x8F if auth_cmd is None else auth_cmd
        return struct.pack(">BBQIHH", cmd & 0xFF, 0x19, account_id, ts, 0, len(enc_jwt)) + enc_jwt
    cmd = 0x85 if auth_cmd is None else auth_cmd
    return struct.pack(">BBQIII", cmd & 0xFF, 0x19, account_id, ts, 0, len(enc_jwt)) + enc_jwt


def build_keepalive_frame() -> bytes:
    return b"\x02\x19"


def build_heartbeat_1d_frame(tcp_key: bytes, tcp_iv: bytes) -> bytes:
    pb = pb_varint(1, 6) + pb_bytes(
        2,
        pb_varint(1, 3) + pb_str(2, CLIENT_VERSION_CODE) + pb_varint(3, 2) + pb_varint(4, 1),
    )
    return build_encrypted_c2s_frame(0x1D, pb, tcp_key, tcp_iv)


def build_squad_create_pb(
    mode_byte: int = 1,
    squad_mode: int = 3,
    region_lang: str = "en",
    sub_mode: int = 1,
) -> bytes:
    return b"".join([
        pb_varint(1, 1),
        pb_bytes(2, b"".join([
            pb_bytes(2, bytes([mode_byte & 0xFF])),
            pb_varint(3, sub_mode),
            pb_varint(4, squad_mode),
            pb_str(5, region_lang),
            pb_bytes(8, pb_str(1, "IDC1") + pb_varint(2, 70) + pb_str(3, COUNTRY_CODE)),
            pb_bytes(8, pb_str(1, "IDC2") + pb_varint(2, 130) + pb_str(3, COUNTRY_CODE)),
            pb_bytes(8, pb_str(1, "IDC3") + pb_varint(2, 140) + pb_str(3, COUNTRY_CODE)),
            pb_varint(9, 1),
            pb_bytes(10, bytes.fromhex("0107090a0b12191a202729")),
            pb_varint(11, 1),
            pb_varint(13, 1),
            pb_bytes(14, bytes.fromhex(OB55_SQUAD_ENV_HEX)),
            pb_varint(19, 329),
            pb_bytes(21, bytes.fromhex("374f5219")),
            bytes.fromhex(OB55_MATCH_TAIL20_HEX).replace(b"\xa2\x01", b"\xc2\x01"),
        ])),
    ])


def build_squad_ready_sync_frame(account_id: int, tcp_key: bytes, tcp_iv: bytes) -> bytes:
    pb = pb_varint(1, 72) + pb_bytes(2, pb_varint(1, account_id))
    return build_encrypted_c2s_frame(0x05, pb, tcp_key, tcp_iv)


def build_squad_match_start_pb(account_id: int, country_code: str = COUNTRY_CODE) -> bytes:
    reg = country_code or COUNTRY_CODE
    return pb_varint(1, 9) + pb_bytes(
        2,
        b"".join([
            pb_varint(1, account_id),
            pb_bytes(7, pb_str(1, "IDC2") + pb_varint(2, 60) + pb_str(3, reg)),
            pb_bytes(7, pb_str(1, "IDC3") + pb_varint(2, 85) + pb_str(3, reg)),
            pb_bytes(7, pb_str(1, "IDC1") + pb_varint(2, 40) + pb_str(3, reg)),
        ]),
    )


def build_match_start_pb(mode_byte: int = 1, sub_mode: int = 15, queue_type: int = 6) -> bytes:
    return b"".join([
        pb_varint(1, 1),
        pb_bytes(2, b"".join([
            pb_bytes(1, bytes([mode_byte & 0xFF])),
            pb_varint(2, sub_mode),
            pb_bytes(7, pb_str(1, "IDC1") + pb_varint(2, 75) + pb_str(3, COUNTRY_CODE)),
            pb_bytes(7, pb_str(1, "IDC2") + pb_varint(2, 130) + pb_str(3, COUNTRY_CODE)),
            pb_bytes(7, pb_str(1, "IDC3") + pb_varint(2, 140) + pb_str(3, COUNTRY_CODE)),
            pb_varint(8, queue_type),
            pb_bytes(9, bytes.fromhex("0107090a0b12191a202729")),
            pb_varint(11, 1),
            pb_bytes(12, bytes.fromhex(OB55_MATCH_ENV_HEX)),
            bytes.fromhex(OB55_MATCH_TAIL20_HEX),
        ])),
    ])


def build_leave_squad_frame(account_id: int, tcp_key: bytes, tcp_iv: bytes) -> bytes:
    pb = pb_varint(1, 7) + pb_bytes(2, pb_varint(1, account_id))
    return build_encrypted_c2s_frame(0x05, pb, tcp_key, tcp_iv)


def _parse_squad_members(body: bytes) -> List[Dict[str, Any]]:
    members: List[Dict[str, Any]] = []
    for fn, wt, val in decode_pb_list(body):
        if fn == 6 and wt == "bytes":
            mf = decode_pb(bytes(val))
            members.append(
                {
                    "account_id": _pb_int(mf, 1),
                    "nickname": _pb_str(mf, 2),
                    "region": _pb_str(mf, 3),
                    "last_seen": _pb_int(mf, 4),
                    "slot_state": _pb_int(mf, 5),
                    "character_id": _pb_int(mf, 6),
                    "level": _pb_int(mf, 7),
                    "avatar_id": _pb_int(mf, 10),
                    "banner_id": _pb_int(mf, 11),
                }
            )
    return members


def parse_squad_payload(sub: int, f5_bytes: bytes) -> Dict[str, Any]:
    f5 = decode_pb(f5_bytes)
    if sub in (6, 8, 58):
        if isinstance(f5.get(3), (bytes, bytearray)):
            inner_raw = bytes(f5[3])
            inner = decode_pb(inner_raw)
            members = _parse_squad_members(inner_raw) or _parse_squad_members(f5_bytes)
            src = inner
        else:
            members = _parse_squad_members(f5_bytes)
            src = f5
        return {
            "event": "SQUAD_UPDATE",
            "sub": sub,
            "actor_id": _pb_int(f5, 1),
            "leader_id": _pb_int(src, 1) or _pb_int(f5, 1),
            "region": _pb_str(src, 2),
            "game_mode": _pb_int(src, 3),
            "squad_mode": _pb_int(src, 4),
            "team_code": _pb_str(src, 11),
            "group_room_id": _pb_str(src, 14),
            "group_session_id": _pb_int(src, 17),
            "members": members,
        }
    if sub == 10:
        inner_raw = bytes(f5[1]) if isinstance(f5.get(1), (bytes, bytearray)) else f5_bytes
        inner = decode_pb(inner_raw)
        return {
            "event": "SQUAD_MATCH_ACK",
            "sub": sub,
            "leader_id": _pb_int(inner, 1),
            "region": _pb_str(inner, 2),
            "game_mode": _pb_int(inner, 3),
            "squad_mode": _pb_int(inner, 4),
            "team_code": _pb_str(inner, 11),
            "group_room_id": _pb_str(inner, 14),
            "group_session_id": _pb_int(inner, 17),
            "members": _parse_squad_members(inner_raw),
        }
    if sub == 14:
        return {
            "event": "SQUAD_MATCHMAKING",
            "sub": sub,
            "leader_id": _pb_int(f5, 1),
            "region": _pb_str(f5, 2),
            "game_mode": _pb_int(f5, 3),
            "squad_mode": _pb_int(f5, 4),
            "team_code": _pb_str(f5, 11),
            "group_room_id": _pb_str(f5, 14),
            "group_session_id": _pb_int(f5, 17),
            "members": _parse_squad_members(f5_bytes),
        }
    if sub == 32:
        return {"event": "SQUAD_ROOM_NOTIFY", "sub": sub, "room_token": _pb_str(f5, 1)}
    if sub == 71 and isinstance(f5.get(13), (bytes, bytearray)):
        f13_raw = bytes(f5[13])
        members_71: List[Dict[str, Any]] = []
        for fn, wt, val in decode_pb_list(f13_raw):
            if fn == 8 and wt == "bytes":
                mf = decode_pb(bytes(val))
                aid = _pb_int(mf, 1)
                if aid:
                    members_71.append({"account_id": aid, "nickname": "", "level": 0})
        return {
            "event": "SQUAD_MEMBER_SYNC",
            "sub": sub,
            "leader_id": _pb_int(f5, 1),
            "group_room_id": _pb_str(f5, 12),
            "members": members_71,
        }
    if sub == 13:
        return {"event": "SQUAD_LEFT", "sub": sub, "account_id": _pb_int(f5, 1)}
    return {
        "event": "SQUAD_CREATED" if sub == 1 else f"SQUAD_SUB_{sub}",
        "sub": sub,
        "leader_id": _pb_int(f5, 1),
        "region": _pb_str(f5, 2),
        "game_mode": _pb_int(f5, 3),
        "squad_mode": _pb_int(f5, 4),
        "team_code": _pb_str(f5, 11),
        "group_room_id": _pb_str(f5, 14),
        "group_session_id": _pb_int(f5, 17),
        "members": _parse_squad_members(f5_bytes),
    }


def parse_match_payload(sub: int, f5_bytes: bytes) -> Dict[str, Any]:
    f5 = decode_pb(f5_bytes)
    if sub == 5:
        return {
            "event": "MATCH_FOUND",
            "sub": sub,
            "match_id": _pb_int(f5, 1),
            "udp_server": _pb_str(f5, 2),
            "udp_key_hex": _pb_str(f5, 3),
            "match_jwt": _pb_str(f5, 4),
            "mode_byte": _pb_int(f5, 6, 1),
            "sub_mode": _pb_int(f5, 7, 15),
            "queue_type": _pb_int(f5, 8, 6),
            "f21": _pb_int(f5, 21, 0),
            "mask": _pb_str(f5, 42, "01324") or "01324",
        }
    if sub == 11:
        raw_mode = f5.get(1)
        if isinstance(raw_mode, (bytes, bytearray)):
            mode_val: Any = raw_mode[0] if len(raw_mode) == 1 else raw_mode.hex()
        else:
            mode_val = raw_mode
        return {
            "event": "QUEUE_ENTERED",
            "sub": sub,
            "mode_byte": mode_val,
            "sub_mode": _pb_int(f5, 2),
            "queue_type": _pb_int(f5, 4),
        }
    return {"event": f"MATCH_SUB_{sub}", "sub": sub}


class TcpFrameReader:
    def __init__(self) -> None:
        self.buf = bytearray()

    def feed(self, data: bytes) -> List[Dict[str, Any]]:
        self.buf.extend(data)
        out: List[Dict[str, Any]] = []
        while len(self.buf) >= 5:
            msg_type = self.buf[0]
            flag = self.buf[1]
            ln = int.from_bytes(self.buf[2:5], "big")
            if ln > 2_000_000:
                del self.buf[0]
                continue
            total = 5 + ln
            if len(self.buf) < total:
                break
            body = bytes(self.buf[5:total])
            del self.buf[:total]

            entry: Dict[str, Any] = {"frame_type": msg_type, "flag": flag, "body_len": ln}
            if msg_type in (0x03, 0x05, 0x08, 0x0A, 0x0D, 0x0E, 0x12, 0x19, 0x1D, 0x27, 0x28):
                try:
                    pb_map = decode_pb(body)
                    sub = int(pb_map.get(4, 0) or 0) if isinstance(pb_map.get(4), int) else 0
                    entry["sub"] = sub
                    if msg_type == 0x05:
                        if isinstance(pb_map.get(5), (bytes, bytearray)):
                            entry["squad"] = parse_squad_payload(sub, bytes(pb_map[5]))
                        elif isinstance(pb_map.get(3), int) and int(pb_map[3]) != 0:
                            entry["squad"] = {"event": "SQUAD_ERROR", "sub": sub, "error_code": int(pb_map[3])}
                    elif msg_type == 0x03:
                        if isinstance(pb_map.get(5), (bytes, bytearray)):
                            entry["match"] = parse_match_payload(sub, bytes(pb_map[5]))
                        elif sub == 14:
                            entry["match"] = {"event": "QUEUE_REJECTED_14", "sub": 14}
                        elif isinstance(pb_map.get(3), int) and int(pb_map[3]) != 0:
                            entry["match"] = {"event": "MATCH_ERROR", "sub": sub, "error_code": int(pb_map[3])}
                except Exception:
                    pass
            out.append(entry)
        return out


def recv_frames(sock: socket.socket, reader: TcpFrameReader, timeout: float = 2.5) -> List[Dict[str, Any]]:
    frames: List[Dict[str, Any]] = []
    deadline = time.time() + timeout
    while True:
        rem = deadline - time.time()
        if rem <= 0:
            break
        rlist, _, _ = select.select([sock], [], [], min(0.5, rem))
        if not rlist:
            if frames:
                break
            continue
        chunk = sock.recv(65536)
        if not chunk:
            raise ConnectionError("Server closed TCP connection")
        frames.extend(reader.feed(chunk))
    return frames


def connect_lobby_and_chat(
    sess: AuthSession, timeout: float = 8.0, connect_chat: bool = True
) -> Tuple[socket.socket, TcpFrameReader, Optional[socket.socket], Optional[TcpFrameReader]]:
    l_host, l_port = parse_host_port(sess.lobby_tcp)
    key, iv = sess.session_blob_f22, sess.session_blob_f23
    ts = sess.login_ts or int(time.time())
    rpt_bytes = bytes.fromhex(OB55_CLIENT_RPT_465_HEX)
    rpt11_bytes = bytes.fromhex(OB55_CLIENT_RPT11_HEX)
    mrpcs_init_bytes = bytes.fromhex(OB55_1D19_INIT_HEX)

    lobby_sock: Optional[socket.socket] = None
    lobby_reader = TcpFrameReader()
    last_err: Optional[Exception] = None
    for cmd in (0x85, 0x75, 0x84, 0x6D, 0x8E):
        sock_try: Optional[socket.socket] = None
        try:
            sock_try = socket.create_connection((l_host, l_port), timeout=timeout)
            reader_try = TcpFrameReader()
            pkt_auth = build_auth_packet(
                sess.account_id, sess.jwt_token, key, iv, is_chat=False, login_ts=ts, auth_cmd=cmd
            )
            pkt_18 = build_encrypted_c2s_frame(
                0x18, pb_varint(1, 2) + pb_bytes(2, pb_varint(2, ts + 1)), key, iv
            )
            pkt_28_2 = build_encrypted_c2s_frame(
                0x28, pb_varint(1, 2) + pb_bytes(2, pb_bytes(1, rpt_bytes)), key, iv
            )
            pkt_28_11 = build_encrypted_c2s_frame(0x28, rpt11_bytes, key, iv)
            pkt_1d_6 = build_heartbeat_1d_frame(key, iv)

            sock_try.sendall(pkt_auth + pkt_18 + pkt_28_2 + pkt_28_11 + pkt_1d_6)
            frames = recv_frames(sock_try, reader_try, 2.5)
            if not frames:
                raise ConnectionError(f"Empty S2C response for lobby auth 0x{cmd:02X}")

            pkt_03_7 = build_encrypted_c2s_frame(
                0x03,
                pb_varint(1, 7) + pb_bytes(2, pb_str(2, "en") + pb_bytes(3, rpt_bytes)),
                key,
                iv,
            )
            pkt_0e = build_encrypted_c2s_frame(0x0E, pb_varint(1, 32), key, iv)
            pkt_05_67 = build_encrypted_c2s_frame(
                0x05,
                pb_varint(1, 67)
                + pb_bytes(
                    2,
                    pb_str(1, "en")
                    + pb_varint(6, 301)
                    + pb_varint(10, 1)
                    + pb_varint(12, 1)
                    + pb_str(13, "")
                    + pb_str(14, "")
                    + pb_bytes(18, pb_varint(1, 2) + pb_varint(2, 4)),
                ),
                key,
                iv,
            )
            pkt_1d_1 = build_encrypted_c2s_frame(0x1D, mrpcs_init_bytes, key, iv)
            sock_try.sendall(pkt_03_7 + pkt_0e + pkt_05_67 + pkt_1d_1)
            recv_frames(sock_try, reader_try, 2.0)

            lobby_sock = sock_try
            lobby_reader = reader_try
            break
        except Exception as exc:
            last_err = exc
            if sock_try is not None:
                try:
                    sock_try.close()
                except Exception:
                    pass

    if lobby_sock is None:
        raise ConnectionError(f"Lobby TCP auth failed on {sess.lobby_tcp}: {last_err}")

    chat_sock: Optional[socket.socket] = None
    chat_reader: Optional[TcpFrameReader] = None
    if connect_chat and sess.chat_tcp:
        c_host, c_port = parse_host_port(sess.chat_tcp)
        for c_cmd in (0x8F, 0x93, 0x71, 0x80, 0x88, 0x7D):
            csock_try: Optional[socket.socket] = None
            try:
                csock_try = socket.create_connection((c_host, c_port), timeout=timeout)
                creader_try = TcpFrameReader()
                pkt_chat_auth = build_auth_packet(
                    sess.account_id, sess.jwt_token, key, iv, is_chat=True, login_ts=ts, auth_cmd=c_cmd
                )
                pkt_12_5 = build_encrypted_c2s_frame(
                    0x12, pb_varint(1, 3) + pb_bytes(2, pb_varint(2, 5) + pb_str(3, "en")), key, iv
                )
                pkt_12_11 = build_encrypted_c2s_frame(
                    0x12, pb_varint(1, 3) + pb_bytes(2, pb_varint(2, 11) + pb_str(3, "en")), key, iv
                )
                pkt_1e_sync = build_encrypted_c2s_frame(0x1E, pb_varint(1, 3) + pb_bytes(2, b""), key, iv)
                csock_try.sendall(pkt_chat_auth + pkt_12_5 + pkt_12_11 + pkt_1e_sync)
                cframes = recv_frames(csock_try, creader_try, 1.5)
                if not cframes:
                    raise ConnectionError(f"Empty S2C response for chat auth 0x{c_cmd:02X}")
                chat_sock = csock_try
                chat_reader = creader_try
                break
            except Exception:
                if csock_try is not None:
                    try:
                        csock_try.close()
                    except Exception:
                        pass

    return lobby_sock, lobby_reader, chat_sock, chat_reader


# ── OB55 Match UDP RUDP + TEA-CBC + OICQ + Mask + CRC7 Client ────────────────
def crc7(buf: bytes, c: int = 0) -> int:
    c &= 0x7F
    for b in buf:
        c = CRC7_TABLE[((2 * c) ^ b) & 0xFF] & 0x7F
    return c


def tea_enc(v0: int, v1: int, k: Tuple[int, int, int, int]) -> Tuple[int, int]:
    s = 0
    for _ in range(TEA_ROUNDS):
        s = (s + TEA_DELTA) & TEA_M
        v0 = (v0 + ((((v1 << 4) + k[0]) & TEA_M) ^ ((v1 + s) & TEA_M) ^ ((v1 >> 5) + k[1]))) & TEA_M
        v1 = (v1 + ((((v0 << 4) + k[2]) & TEA_M) ^ ((v0 + s) & TEA_M) ^ ((v0 >> 5) + k[3]))) & TEA_M
    return v0, v1


def tea_dec(v0: int, v1: int, k: Tuple[int, int, int, int]) -> Tuple[int, int]:
    s = (TEA_DELTA * TEA_ROUNDS) & TEA_M
    for _ in range(TEA_ROUNDS):
        v1 = (v1 - ((((v0 << 4) + k[2]) & TEA_M) ^ ((v0 + s) & TEA_M) ^ ((v0 >> 5) + k[3]))) & TEA_M
        v0 = (v0 - ((((v1 << 4) + k[0]) & TEA_M) ^ ((v1 + s) & TEA_M) ^ ((v1 >> 5) + k[1]))) & TEA_M
        s = (s - TEA_DELTA) & TEA_M
    return v0, v1


def tea_cbc_encrypt(padded: bytes, key: bytes) -> bytes:
    k = struct.unpack("<4I", key)
    out = bytearray(len(padded))
    prev_c = bytearray(8)
    prev_i = bytearray(8)
    for i in range(0, len(padded), 8):
        p_blk = padded[i : i + 8]
        x = bytes(a ^ b for a, b in zip(p_blk, prev_c))
        e = struct.pack("<2I", *tea_enc(*struct.unpack("<2I", x), k))
        c_blk = bytes(a ^ b for a, b in zip(e, prev_i))
        out[i : i + 8] = c_blk
        prev_c[:] = c_blk
        prev_i[:] = x
    return bytes(out)


def tea_cbc_decrypt(body: bytes, key: bytes) -> bytes:
    k = struct.unpack("<4I", key)
    out = bytearray(len(body))
    prev_c = bytearray(8)
    prev_i = bytearray(8)
    for i in range(0, len(body), 8):
        blk = body[i : i + 8]
        x = bytes(a ^ b for a, b in zip(blk, prev_i))
        d = struct.pack("<2I", *tea_dec(*struct.unpack("<2I", x), k))
        out[i : i + 8] = bytes(a ^ b for a, b in zip(d, prev_c))
        prev_c[:] = blk
        prev_i[:] = d
    return bytes(out)


def oicq_pad(plain: bytes) -> bytes:
    pad_len = (8 - ((len(plain) + 10) % 8)) % 8
    first_byte = (pad_len & 0x07) | (random.randint(0, 31) << 3)
    prefix = bytes([first_byte]) + os.urandom(2 + pad_len)
    return prefix + plain + (b"\x00" * 7)


def oicq_unpad(padded: bytes) -> Optional[bytes]:
    if len(padded) < 8 or any(padded[-7:]):
        return None
    s = 3 + (padded[0] & 0x07)
    e = len(padded) - 7
    return padded[s:e] if s <= e else None


def build_udp_packet(
    cmd: int,
    send_option: int,
    flags: int,
    order_id: Optional[int],
    plain: bytes,
    key: bytes,
    mask: str = "01324",
    b0: int = 0x5E,
) -> bytes:
    k0 = key[0]
    if flags & 1:
        body = tea_cbc_encrypt(oicq_pad(plain), key)
    else:
        body = plain

    lay = [int(c) for c in mask]
    if order_id is None:
        lay = [c for c in lay if c != 2]
        vals = {0: send_option & 0xFF, 1: cmd & 0xFFFF, 3: flags & 0xFF, 4: len(body) & 0xFFFF}
    else:
        vals = {
            0: send_option & 0xFF,
            1: cmd & 0xFFFF,
            2: order_id & 0xFFFF,
            3: flags & 0xFF,
            4: len(body) & 0xFFFF,
        }

    hdr = bytearray()
    for code in lay:
        sz = UDP_FIELD_SIZES[code]
        v = vals[code]
        if sz == 1:
            hdr.append((v ^ k0) & 0xFF)
        else:
            hdr.append(((v & 0xFF) ^ k0) & 0xFF)
            hdr.append((((v >> 8) & 0xFF) ^ k0) & 0xFF)

    payload_after_crc = bytes(hdr) + body
    c7 = crc7(payload_after_crc) & 0x7F
    return bytes([b0 & 0xFF, c7]) + payload_after_crc


def decode_udp_s2c(data: bytes, key: bytes, mask: str = "01324") -> Tuple[Optional[Dict[str, Any]], Optional[bytes]]:
    if len(data) < 8:
        return None, None
    k0 = key[0]
    v80 = (k0 << 8) | k0
    base_lay = [int(c) for c in mask]
    non_rudp_lay = [c for c in base_lay if c != 2]
    for is_rudp, lay in ((True, base_lay), (False, non_rudp_lay)):
        off = 2
        f: Dict[str, Any] = {}
        ok = True
        for code in lay:
            sz = UDP_FIELD_SIZES[code]
            if off + sz > len(data):
                ok = False
                break
            f[UDP_FIELD_NAMES[code]] = (
                (data[off] ^ k0)
                if sz == 1
                else (((data[off] | (data[off + 1] << 8)) ^ v80) & 0xFFFF)
            )
            off += sz
        if not ok or f["flags"] > 7 or f["sendOption"] > 7:
            continue
        rem = len(data) - off
        body_start = None
        if f["length"] == rem:
            body_start = off
        elif (f["sendOption"] & 4) and rem >= 3:
            ext_cnt = data[off + 2] ^ k0
            ext_total = 3 + ext_cnt
            if rem == ext_total + f["length"]:
                body_start = off + ext_total
        if body_start is None:
            continue

        body = data[body_start:]
        if f["flags"] & 1:
            if len(body) < 8 or len(body) % 8 != 0:
                continue
            plain = oicq_unpad(tea_cbc_decrypt(body, key))
            if plain is None:
                continue
        else:
            plain = body
        f["is_rudp"] = is_rudp
        return f, plain
    return None, None


def _float32_bits(val: float) -> int:
    return struct.unpack("<I", struct.pack("<f", float(val)))[0]


def build_c2s_move_2001(
    sx: int,
    sy: int,
    sz: int,
    heading_rad: float,
    match_ms: int,
    entity_slot_id: int = 7,
    speed: int = 500,
    moving: bool = True,
    step_seq: int = 76,
    move_state: Optional[str] = None,
    vy: int = 0,
) -> bytes:
    """Build exact OB55 C2S_MOVE (cmd=2001): dynamic entity tag + 23 ZigZag-encoded varints."""
    cx = math.cos(heading_rad)
    sz_dir = math.sin(heading_rad)
    fx = zz_enc(round(cx * 100.0))
    fz = zz_enc(round(sz_dir * 100.0))

    state = move_state or ("run" if moving else "idle")
    if state == "skydive":
        v12, v13 = 4, 0
        gx, gz = 0, 200
        vx = zz_enc(round(cx * speed))
        vz = zz_enc(round(sz_dir * speed))
        vy_enc = zz_enc(int(vy or -1200))
    elif state == "parachute":
        v12, v13 = 2, 0
        gx, gz = 0, 200
        vx = zz_enc(round(cx * speed))
        vz = zz_enc(round(sz_dir * speed))
        vy_enc = zz_enc(int(vy or -1000))
    elif state == "jump":
        v12, v13 = 1, 11
        gx, gz = 0, 0
        vx = zz_enc(round(cx * speed)) if moving else 0
        vz = zz_enc(round(sz_dir * speed)) if moving else 0
        vy_enc = zz_enc(int(vy))
    elif state == "run" and moving:
        v12, v13 = 0, 2
        gx, gz = fx, fz
        vx = zz_enc(round(cx * speed))
        vz = zz_enc(round(sz_dir * speed))
        vy_enc = 0
    else:
        v12, v13 = 0, 1
        gx, gz = 0, 0
        vx, vz, vy_enc = 0, 0, 0

    entity_tag = encode_varint((1 << 24) | (int(entity_slot_id) & 0xFFFFFF))
    vars_23 = [
        zz_enc(int(sx)),
        zz_enc(int(sy)),
        zz_enc(int(sz)),
        fx,
        0,
        fz,
        gx,
        gz,
        vx,
        vy_enc,
        vz,
        v12,
        v13,
        _float32_bits(cx),
        _float32_bits(0.0),
        _float32_bits(sz_dir),
        0,
        0,
        step_seq & 0x3FF,
        0,
        0,
        0,
        max(1, int(match_ms)),
    ]
    return entity_tag + b"".join(encode_varint(v) for v in vars_23)


def _try_parse_signed_xyz_varints(buf: bytes, offset: int) -> Optional[Tuple[int, int, int]]:
    try:
        rx, idx = read_varint(buf, offset)
        ry, idx = read_varint(buf, idx)
        rz, idx = read_varint(buf, idx)
        sx, sy, sz = zz_dec(rx), zz_dec(ry), zz_dec(rz)
        if abs(sx) <= 1_500_000 and -5_000 <= sy <= 1_600_000 and abs(sz) <= 1_500_000:
            if (abs(sx) > 1000 or abs(sz) > 1000) and not (sx == 0 and sy == 0):
                return sx, sy, sz
    except Exception:
        pass
    return None


def parse_s2c_entities(
    cmd: int, plain: bytes
) -> Tuple[Optional[int], Optional[Tuple[int, int, int]], List[Tuple[int, int, int, int]]]:
    """Extract (own_slot_id, own_signed_xyz, [(slot_id, sx, sy, sz), ...]) from S2C 2001/2012/2038/2011."""
    if not plain or len(plain) < 10:
        return None, None, []
    if cmd == 2001 and plain[:2] == b"\x00\x02":
        try:
            slot_id, idx = read_varint(plain, 2)
            pos = _try_parse_signed_xyz_varints(plain, idx)
            if 0 < slot_id < 10_000:
                return slot_id, pos, []
        except Exception:
            pass
        return None, None, []

    entities: List[Tuple[int, int, int, int]] = []
    if cmd in (2012, 2038) and plain[0] == 0x00 and len(plain) >= 10:
        try:
            cnt_raw, idx = read_varint(plain, 1)
            cnt_hint = max(1, cnt_raw // 2)
            vs: List[int] = []
            while idx < len(plain):
                v, idx = read_varint(plain, idx)
                vs.append(v)
            i = 0
            n = len(vs)
            while i + 9 < n and len(entities) < cnt_hint:
                slot = vs[i]
                if 1 <= slot <= 150:
                    sx, sy, sz = zz_dec(vs[i + 1]), zz_dec(vs[i + 2]), zz_dec(vs[i + 3])
                    if (
                        abs(sx) <= 1_500_000
                        and -5_000 <= sy <= 1_600_000
                        and abs(sz) <= 1_500_000
                        and (abs(sx) > 1000 or abs(sz) > 1000)
                        and not (sx == 0 and sy == 0)
                    ):
                        entities.append((slot, sx, sy, sz))
                        j = i + 9
                        while j < n and vs[j] == 0 and (j - i) < 15:
                            j += 1
                        if j + 3 < n:
                            s_nxt = vs[j]
                            nx, ny, nz = zz_dec(vs[j + 1]), zz_dec(vs[j + 2]), zz_dec(vs[j + 3])
                            nxt_ok = (
                                1 <= s_nxt <= 150
                                and abs(nx) <= 1_500_000
                                and -5_000 <= ny <= 1_600_000
                                and abs(nz) <= 1_500_000
                                and (abs(nx) > 1000 or abs(nz) > 1000)
                                and not (nx == 0 and ny == 0)
                            )
                            if not nxt_ok:
                                for k in range(i + 9, min(n - 3, i + 18)):
                                    if 1 <= vs[k] <= 150:
                                        kx, ky, kz = zz_dec(vs[k + 1]), zz_dec(vs[k + 2]), zz_dec(vs[k + 3])
                                        if (
                                            abs(kx) <= 1_500_000
                                            and -5_000 <= ky <= 1_600_000
                                            and abs(kz) <= 1_500_000
                                            and (abs(kx) > 1000 or abs(kz) > 1000)
                                            and not (kx == 0 and ky == 0)
                                        ):
                                            j = k
                                            break
                        i = j
                        continue
                i += 1
        except Exception:
            pass
        return None, None, entities

    if cmd == 2011 and len(plain) >= 16:
        for off in (4, 5, 6, 7, 8):
            try:
                slot_cand, _ = read_varint(plain, off - 1) if off >= 2 else (0, off)
                pos = _try_parse_signed_xyz_varints(plain, off)
                if pos:
                    sid = slot_cand if 1 <= slot_cand <= 150 else 0
                    entities.append((sid, pos[0], pos[1], pos[2]))
                    break
            except Exception:
                pass
    return None, None, entities


def parse_s2c_position(
    cmd: int, plain: bytes
) -> Tuple[Optional[int], Optional[Tuple[int, int, int]], Optional[Tuple[int, int, int]]]:
    """Backward-compatible single-target helper returning (own_slot_id, own_signed_xyz, first_peer_xyz)."""
    own_slot, own_pos, ents = parse_s2c_entities(cmd, plain)
    first_peer = (ents[0][1], ents[0][2], ents[0][3]) if ents else None
    return own_slot, own_pos, first_peer


def parse_s2c_damage_2010(
    plain: bytes, own_slot_id: Optional[int]
) -> Optional[Tuple[int, int]]:
    """Decode S2C cmd=2010 hit/damage event: [attacker_tag, victim_tag, weapon, seq, 0, dmg].
    Returns (attacker_slot_id, damage_amount) when our own entity slot takes damage.
    """
    if own_slot_id is None or not plain or len(plain) < 8:
        return None
    try:
        idx = 0
        vs: List[int] = []
        while idx < len(plain) and len(vs) < 10:
            v, idx = read_varint(plain, idx)
            vs.append(v)
        if len(vs) >= 4:
            attacker_slot = vs[0] & 0xFFFFFF
            victim_slot = vs[1] & 0xFFFFFF
            if victim_slot == own_slot_id and attacker_slot != own_slot_id:
                dmg = vs[5] if len(vs) > 5 and 0 < vs[5] < 1000 else 1
                return attacker_slot, dmg
    except Exception:
        pass
    return None


def build_match_loading_payload(
    account_id: int,
    match_id: int,
    region: str,
    jwt_tail: str,
    mode_byte: int = 1,
    sub_mode: int = 15,
    queue_type: int = 6,
    ticks_2: Optional[int] = None,
    session_hash: Optional[str] = None,
    f21: Optional[int] = None,
    teammate_ids: Optional[List[int]] = None,
) -> bytes:
    reg_b = (region or COUNTRY_CODE).encode("utf-8")
    ver_b = CLIENT_VERSION.encode("utf-8")
    vcode_b = CLIENT_VERSION_CODE.encode("utf-8")
    hosts_b = (
        b"csoversea.stronghold.freefiremobile.com;0.0.0.0;"
        b"34.126.76.45;34.87.177.14;34.87.170.230;35.185.183.57"
    )
    if ticks_2 is None:
        ticks_2 = (int(time.time() * 10_000_000) + 621355968000000000) * 2
    if session_hash is None:
        session_hash = hashlib.sha256(
            f"{account_id}:{match_id}:{ticks_2}".encode("utf-8")
        ).hexdigest()
    hash_b = session_hash.encode("ascii")
    ip_b = b"127.0.0.1"
    tail_b = (jwt_tail or "").encode("utf-8")
    mates = [int(x) for x in (teammate_ids or []) if int(x) and int(x) != int(account_id)]
    if mates:
        mate_block = encode_varint(len(mates) * 2) + b"".join(encode_varint(tid) + b"\x01" for tid in mates)
    else:
        mate_block = b"\x00"
    flag21 = (3 if sub_mode == 15 else 0) if f21 is None else int(f21)

    return b"".join([
        encode_varint(account_id),
        encode_varint(match_id),
        encode_varint(mode_byte),
        encode_varint(sub_mode),
        encode_varint(match_id),
        bytes.fromhex("010000000000000102030101"),
        encode_varint(len(reg_b) * 2) + reg_b,
        bytes.fromhex("0001030001000004"),
        encode_varint(len(ver_b) * 2) + ver_b,
        encode_varint(len(vcode_b) * 2) + vcode_b,
        encode_varint(len(hosts_b) * 2) + hosts_b,
        b"\x00\x00",
        bytes([1 if mates else 0]),
        bytes.fromhex("0000000100000000000000000000"),
        mate_block,
        bytes.fromhex("000100000000000100000000"),
        bytes([flag21 & 0xFF, queue_type & 0xFF, 0]),
        encode_varint(ticks_2),
        bytes.fromhex("0200"),
        encode_varint(len(ip_b) * 2) + ip_b,
        encode_varint(len(hash_b) * 2) + hash_b,
        encode_varint(len(tail_b) * 2) + tail_b,
    ])


def run_udp_match_companion(
    sess: AuthSession,
    match_info: Dict[str, Any],
    log_path: str,
    match_duration: float = 0.0,
    lobby_sock: Optional[socket.socket] = None,
    lobby_reader: Optional[TcpFrameReader] = None,
    move_hz: float = 10.0,
    stop_event: Optional[threading.Event] = None,
    damage_escape: bool = True,
    state_cb: Optional[Callable[[Dict[str, Any]], None]] = None,
    notify_cb: Optional[Callable[[str], None]] = None,
) -> None:
    udp_server = match_info["udp_server"]
    match_id = int(match_info["match_id"])
    key = bytes.fromhex(match_info["udp_key_hex"])
    mask = match_info.get("mask") or "01324"
    match_jwt = match_info.get("match_jwt") or ""
    host, port = parse_host_port(udp_server)

    udp_sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    udp_sock.setblocking(False)
    udp_sock.connect((host, port))

    _write_log(log_path, f"[UDP] Connecting {udp_server} | match_id={match_id} | mask={mask}")
    tag = f"{sess.account_id}_2505".encode("utf-8")
    hello_plain = struct.pack("<I", len(tag)) + tag + b"\x01" + (b"\x00" * 8)

    udp_sock.send(build_udp_packet(1, 1, 1, 0, hello_plain, key, mask, b0=0x5B))
    hello_ok = False
    t_wait = time.time() + 4.0
    while time.time() < t_wait:
        if stop_event is not None and stop_event.is_set():
            udp_sock.close()
            return
        rlist, _, _ = select.select([udp_sock], [], [], 0.5)
        if rlist:
            try:
                pkt = udp_sock.recv(4096)
                hdr, _ = decode_udp_s2c(pkt, key, mask)
                if hdr and hdr["cmd"] in (1, 2):
                    hello_ok = True
                    break
            except Exception:
                pass
    _write_log(
        log_path,
        f"[UDP] HELLO {'accepted' if hello_ok else 'sent (no ACK yet, continuing)'} -> sending MATCH_PROCESS & MATCH_LOADING ...",
    )

    udp_sock.send(build_udp_packet(6, 0, 1, None, b"\x01\x00", key, mask, b0=0x67))
    t0_ms = int(time.time() * 1000) & 0xFFFFFFFF
    udp_sock.send(build_udp_packet(3, 0, 0, None, struct.pack("<II", t0_ms, 0), key, mask, b0=0x64))

    jwt_bytes = match_jwt.encode("utf-8")
    split_idx = min(1060, max(0, len(jwt_bytes) - 67))
    proc_plain = encode_varint(split_idx * 2) + jwt_bytes[:split_idx]
    load_plain = build_match_loading_payload(
        sess.account_id,
        match_id,
        sess.region,
        jwt_bytes[split_idx:].decode("utf-8", "replace"),
        mode_byte=int(match_info.get("mode_byte") or 1),
        sub_mode=int(match_info.get("sub_mode") or 15),
        queue_type=int(match_info.get("queue_type") or 6),
        f21=match_info.get("f21"),
        teammate_ids=match_info.get("teammate_ids"),
    )
    udp_sock.send(build_udp_packet(447, 2, 1, 0, proc_plain, key, mask, b0=0x62))
    time.sleep(0.05)
    udp_sock.send(build_udp_packet(448, 2, 1, 1, load_plain, key, mask, b0=0x5D))
    _write_log(log_path, f"[UDP] Match active! Waiting for server spawn slot_id, then moving @ {move_hz:.0f}Hz.")

    t_start = time.time()
    last_ping = t_start
    last_sync = t_start
    last_move = t_start
    last_tcp_hb = t_start
    last_s2c = t_start
    last_stat = t_start
    s2c_count = 0
    ack_count = 0
    move_count = 0
    highest_ack = 0
    move_interval = 1.0 / max(1.0, min(20.0, move_hz))

    # Signed world coordinates (decoded from ZigZag S2C cmd=2001)
    bot_sx, bot_sy, bot_sz = 0, 15000, 0
    own_slot_id: Optional[int] = None
    tracked_entities: Dict[int, Tuple[int, int, int, float]] = {}
    # Spatial ground-height cache keyed by 4m x 4m grid cell -> (gx, gy, gz, ts)
    ground_grid: Dict[Tuple[int, int], Tuple[int, int, int, float]] = {}
    anchor_x: Optional[int] = None
    anchor_z: Optional[int] = None
    anchor_y: int = 12_000
    plane_first_seen: Optional[float] = None
    skydive_started_at: float = 0.0
    airborne_phase: str = "wait_spawn"  # wait_spawn | wait_island | plane | skydive | parachute | ground
    locked_slot: Optional[int] = None
    locked_until = 0.0
    prev_s2c_own_pos: Optional[Tuple[int, int, int]] = None
    s2c_freeze_count = 0
    obstacle_turn_until = 0.0
    zone_x: float = 0.0
    zone_z: float = 0.0
    zone_initialized = False

    # Damage reaction & multi-phase movement state
    damage_evade_until = 0.0
    last_attacker_slot: Optional[int] = None
    damage_hits = 0
    total_damage_taken = 0
    last_dmg_alert = 0.0

    move_phase = "WAIT_SPAWN"
    phase_until = t_start + random.uniform(2.8, 5.0)
    heading_rad = random.uniform(0.0, 2.0 * math.pi)
    zig_sign = 1.0
    next_zig_flip = t_start + 0.9
    sync_tick = 180

    def _estimate_ground_y(qx: int, qz: int, fallback_y: int) -> Tuple[int, Optional[Tuple[int, int, int]]]:
        """Estimate safe terrain elevation near (qx, qz) from live grounded entities (never underground)."""
        near: List[Tuple[float, int, int, int]] = []
        for gx, gy, gz, gts in ground_grid.values():
            if (now - gts) > 120.0:
                continue
            d = math.hypot(gx - qx, gz - qz)
            if d <= 45_000.0:
                near.append((d, gx, gy, gz))
        if not near:
            return max(500, fallback_y), None
        near.sort(key=lambda item: item[0])
        top = near[:6]
        nearest_pt = (top[0][1], top[0][2], top[0][3])
        if top[0][0] <= 1_800.0:
            return max(400, top[0][2] + 80), nearest_pt
        w_sum = 0.0
        y_sum = 0.0
        max_close_y = 0
        for d, _, gy, _ in top:
            w = 1.0 / (max(200.0, d) ** 1.4)
            w_sum += w
            y_sum += w * gy
            if d <= 18_000.0 and gy > max_close_y:
                max_close_y = gy
        est = int(round(y_sum / max(1e-9, w_sum)))
        # Slight upward bias near slopes so we walk onto hills rather than clipping beneath them
        if max_close_y > est and top[0][0] <= 18_000.0:
            est = int(round(est * 0.55 + max_close_y * 0.45))
        return max(400, est + 80), nearest_pt

    try:
        while True:
            if stop_event is not None and stop_event.is_set():
                _write_log(log_path, "[UDP] Stop requested — leaving match UDP loop.")
                break

            now = time.time()
            if match_duration > 0 and (now - t_start) >= match_duration:
                _write_log(log_path, f"[UDP] Match duration {match_duration}s reached.")
                break

            if (now - last_s2c) > 25.0 and s2c_count > 0:
                _write_log(log_path, "[UDP] No S2C packets for 25s — match finished.")
                break

            if (now - last_ping) >= 1.5:
                dt_ms = int((now - t_start) * 1000) & 0xFFFFFFFF
                udp_sock.send(build_udp_packet(3, 0, 0, None, struct.pack("<II", dt_ms, 0), key, mask, b0=0x64))
                last_ping = now

            if (now - last_sync) >= 1.0:
                sync_tick += 40
                udp_sock.send(build_udp_packet(2000, 0, 0, None, encode_varint(sync_tick), key, mask, b0=0x5F))
                last_sync = now

            # Only send C2S 2001 AFTER real server spawn slot_id is latched from S2C 2001
            if own_slot_id is not None and (now - last_move) >= move_interval:
                active_slot = own_slot_id
                elapsed_s = now - t_start

                stale_slots = [sid for sid, (_, _, _, ts) in tracked_entities.items() if (now - ts) > 10.0]
                for sid in stale_slots:
                    tracked_entities.pop(sid, None)
                    if locked_slot == sid:
                        locked_slot = None

                # Collect live grounded candidates (300 <= ey <= 65000)
                grounded_candidates: List[Tuple[float, int, int, int, int]] = []
                for sid, (ex, ey, ez, _) in tracked_entities.items():
                    if sid == active_slot:
                        continue
                    if not (300 <= ey <= 65_000):
                        continue
                    d = math.hypot(ex - bot_sx, ez - bot_sz)
                    if d <= 320_000.0:
                        grounded_candidates.append((d, sid, ex, ey, ez))
                grounded_candidates.sort(key=lambda item: item[0])

                # Waiting Island (sy > 500_000) -> stay quietly on waiting island without flying off
                if bot_sy > 500_000:
                    airborne_phase = "wait_island"
                    move_phase = "WAIT_ISLAND"
                    last_move = now
                else:
                    # Plane / Skydiving / Parachute phase (BR drop!)
                    skip_ground_move = False
                    if bot_sy >= 250_000 and airborne_phase in ("wait_spawn", "wait_island", "plane"):
                        airborne_phase = "plane"
                        if plane_first_seen is None:
                            plane_first_seen = now
                            _write_log(log_path, f"[UDP] Plane ride started at xyz=({bot_sx},{bot_sy},{bot_sz})")
                        ready_to_jump = (now - plane_first_seen) >= 6.5 and (
                            len(grounded_candidates) > 0 or (now - plane_first_seen) >= 10.5
                        )
                        if not ready_to_jump:
                            move_phase = "PLANE_RIDE"
                            last_move = now
                            skip_ground_move = True
                        else:
                            airborne_phase = "skydive"
                            skydive_started_at = now
                            _write_log(log_path, f"[UDP] Jumping from plane! grounded_refs={len(grounded_candidates)}")

                    if not skip_ground_move and airborne_phase in ("skydive", "parachute"):
                        # Choose landing target: nearest grounded player/teammate (guaranteed valid terrain!)
                        if grounded_candidates:
                            _, _, lx, ly, lz = grounded_candidates[0]
                        elif ground_grid:
                            latest = max(ground_grid.values(), key=lambda g: g[3])
                            lx, ly, lz = latest[0], latest[1], latest[2]
                        else:
                            lx = int(bot_sx * 0.5)
                            lz = int(bot_sz * 0.5)
                            ly = 13_500

                        land_y = max(1_200, min(55_000, ly + 80))
                        dist_to_land = math.hypot(lx - bot_sx, lz - bot_sz)
                        heading_rad = math.atan2(lz - bot_sz, lx - bot_sx) if dist_to_land > 400.0 else heading_rad

                        if bot_sy > land_y + 45_000:
                            airborne_phase = "skydive"
                            move_phase = "SKYDIVING"
                            fall_vy = -1200
                            horiz_speed = 750 if dist_to_land > 3_000 else 250
                            c2s_state = "skydive"
                        else:
                            airborne_phase = "parachute"
                            move_phase = "PARACHUTE"
                            fall_vy = -1000
                            horiz_speed = 480 if dist_to_land > 1_200 else 150
                            c2s_state = "parachute"

                        step_h = min(dist_to_land, float(horiz_speed) * (move_interval / 0.1))
                        if dist_to_land > 400.0:
                            bot_sx = max(-900_000, min(900_000, int(round(bot_sx + math.cos(heading_rad) * step_h))))
                            bot_sz = max(-900_000, min(900_000, int(round(bot_sz + math.sin(heading_rad) * step_h))))
                        next_sy = bot_sy + int(round(fall_vy * (move_interval / 0.1)))
                        if next_sy <= land_y:
                            bot_sy = land_y
                            airborne_phase = "ground"
                            move_phase = "LANDED"
                            anchor_x, anchor_y, anchor_z = bot_sx, bot_sy, bot_sz
                            c2s_state = "idle"
                            fall_vy = 0
                            _write_log(log_path, f"[UDP] Landed safely on ground: xyz=({bot_sx},{bot_sy},{bot_sz})")
                        else:
                            bot_sy = next_sy

                        match_ms = 10_000 + int(elapsed_s * 1000)
                        move_plain = build_c2s_move_2001(
                            bot_sx,
                            bot_sy,
                            bot_sz,
                            heading_rad,
                            match_ms=match_ms,
                            entity_slot_id=active_slot,
                            speed=horiz_speed,
                            moving=True,
                            step_seq=(76 + move_count) & 0x3FF,
                            move_state=c2s_state,
                            vy=fall_vy,
                        )
                        udp_sock.send(build_udp_packet(2001, 0, 0, None, move_plain, key, mask, b0=0x66))
                        move_count += 1
                        last_move = now
                    elif not skip_ground_move:
                        # Ensure ground state is initialized once on ground
                        airborne_phase = "ground"
                        if anchor_x is None or anchor_z is None:
                            anchor_x, anchor_y, anchor_z = bot_sx, max(400, bot_sy), bot_sz

                        # Live Safe Zone centroid from active grounded players (or inward map anchor)
                        if len(grounded_candidates) >= 2:
                            cx = sum(item[2] for item in grounded_candidates) / len(grounded_candidates)
                            cz = sum(item[4] for item in grounded_candidates) / len(grounded_candidates)
                            if not zone_initialized:
                                zone_x, zone_z = cx, cz
                                zone_initialized = True
                            else:
                                zone_x = zone_x * 0.85 + cx * 0.15
                                zone_z = zone_z * 0.85 + cz * 0.15
                        elif not zone_initialized:
                            zone_x = bot_sx * 0.45
                            zone_z = bot_sz * 0.45
                            zone_initialized = True

                        shrink_frac = min(1.0, max(0.0, (elapsed_s - 35.0) / 180.0))
                        safe_radius = 140_000.0 - shrink_frac * 122_000.0
                        dist_to_zone = math.hypot(zone_x - bot_sx, zone_z - bot_sz)
                        zone_angle = math.atan2(zone_z - bot_sz, zone_x - bot_sx)

                        target_tuple: Optional[Tuple[float, int, int, int, int]] = None
                        if now >= obstacle_turn_until:
                            if locked_slot is not None and locked_slot in tracked_entities and now < locked_until:
                                lx, ly, lz, _ = tracked_entities[locked_slot]
                                ld = math.hypot(lx - bot_sx, lz - bot_sz)
                                if ld <= 150_000.0 and 300 <= ly <= 65_000:
                                    target_tuple = (ld, locked_slot, lx, ly, lz)
                            if target_tuple is None and grounded_candidates:
                                best_d, best_sid, best_x, best_y, best_z = grounded_candidates[0]
                                if best_d <= 140_000.0:
                                    locked_slot = best_sid
                                    locked_until = now + 4.0
                                    target_tuple = (best_d, best_sid, best_x, best_y, best_z)

                        if now >= next_zig_flip:
                            zig_sign = -zig_sign
                            next_zig_flip = now + random.uniform(0.65, 1.35)

                        is_moving = True
                        speed_val = 440
                        do_hop = False

                        # Priority 0: Taking damage (S2C 2010) -> sprint + serpentine dodge straight toward Safe Zone!
                        if damage_escape and now < damage_evade_until:
                            move_phase = "DAMAGE_SAFE_ESCAPE"
                            escape_angle = zone_angle
                            if last_attacker_slot is not None and last_attacker_slot in tracked_entities and dist_to_zone < safe_radius:
                                ax, _, az, _ = tracked_entities[last_attacker_slot]
                                away_angle = math.atan2(bot_sz - az, bot_sx - ax)
                                vx = 0.75 * math.cos(zone_angle) + 0.25 * math.cos(away_angle)
                                vz = 0.75 * math.sin(zone_angle) + 0.25 * math.sin(away_angle)
                                escape_angle = math.atan2(vz, vx)
                            heading_rad = (escape_angle + math.sin(elapsed_s * 5.2) * 0.34) % (2.0 * math.pi)
                            speed_val = 470
                            do_hop = (move_count % 45) in (0, 1)

                        # Priority 0.5: Detour around detected obstacle/wall
                        elif now < obstacle_turn_until:
                            move_phase = "OBSTACLE_DETOUR"
                            speed_val = 430

                        # Priority 1: Outside Safe Zone -> Sprint steadily toward Safe Zone center!
                        elif dist_to_zone > safe_radius:
                            move_phase = "SAFE_ZONE_RUN"
                            heading_rad = (zone_angle + math.sin(elapsed_s * 2.4) * 0.18) % (2.0 * math.pi)
                            speed_val = 460
                            do_hop = (move_count % 55) in (0, 1)

                        # Priority 2: Active grounded player/enemy detected -> approach & engage using real terrain path
                        elif target_tuple is not None:
                            tdist, _, tx, ty, tz = target_tuple
                            to_target = math.atan2(tz - bot_sz, tx - bot_sx)
                            anchor_x, anchor_y, anchor_z = tx, ty, tz
                            if tdist > 1_800.0:
                                move_phase = "APPROACH_ENEMY"
                                heading_rad = (to_target + zig_sign * 0.22) % (2.0 * math.pi)
                                speed_val = 440
                                do_hop = (move_count % 60) in (0, 1)
                            else:
                                combat_modes = ("CLOSE_STRAFE", "CLOSE_BACKSTEP", "CLOSE_PEEK", "CLOSE_ORBIT")
                                if now >= phase_until or move_phase not in combat_modes:
                                    move_phase = random.choices(
                                        list(combat_modes),
                                        weights=[0.42, 0.22, 0.20, 0.16],
                                    )[0]
                                    phase_until = now + random.uniform(0.9, 1.9)
                                if move_phase == "CLOSE_STRAFE":
                                    heading_rad = (to_target + zig_sign * 1.32) % (2.0 * math.pi)
                                    speed_val = 420
                                    do_hop = (move_count % 40) in (0, 1)
                                elif move_phase == "CLOSE_BACKSTEP":
                                    heading_rad = (to_target + math.pi + zig_sign * 0.35) % (2.0 * math.pi)
                                    speed_val = 350
                                elif move_phase == "CLOSE_PEEK":
                                    heading_rad = to_target % (2.0 * math.pi)
                                    is_moving = False
                                    speed_val = 0
                                else:
                                    heading_rad = (to_target + zig_sign * 1.48) % (2.0 * math.pi)
                                    speed_val = 380

                        # Priority 3: Varied roaming around verified safe ground anchor (prevents blind cliff/mountain underground)
                        else:
                            roam_modes = (
                                "STRAIGHT_SPRINT",
                                "SERPENTINE_WEAVE",
                                "ZIGZAG_DASH",
                                "CROUCH_SNEAK",
                                "SAFE_ZONE_PUSH",
                                "IDLE_SCAN",
                                "EMOTE_HOP",
                            )
                            if now >= phase_until or move_phase not in roam_modes:
                                move_phase = random.choices(
                                    list(roam_modes),
                                    weights=[0.24, 0.24, 0.16, 0.12, 0.12, 0.07, 0.05],
                                )[0]
                                if move_phase in ("IDLE_SCAN", "EMOTE_HOP"):
                                    phase_until = now + random.uniform(1.1, 2.2)
                                elif move_phase == "CROUCH_SNEAK":
                                    phase_until = now + random.uniform(2.0, 3.8)
                                else:
                                    phase_until = now + random.uniform(2.4, 4.8)

                                dist_anchor = math.hypot(anchor_x - bot_sx, anchor_z - bot_sz)
                                if dist_anchor > 14_000.0:
                                    to_anc = math.atan2(anchor_z - bot_sz, anchor_x - bot_sx)
                                    heading_rad = (to_anc + random.uniform(-0.35, 0.35)) % (2.0 * math.pi)
                                elif move_phase == "SAFE_ZONE_PUSH" and ground_grid:
                                    heading_rad = (zone_angle + random.uniform(-0.22, 0.22)) % (2.0 * math.pi)
                                else:
                                    heading_rad = random.uniform(0.0, 2.0 * math.pi)

                            if move_phase == "IDLE_SCAN":
                                is_moving = False
                                speed_val = 0
                                heading_rad = (heading_rad + zig_sign * 0.08) % (2.0 * math.pi)
                            elif move_phase == "EMOTE_HOP":
                                is_moving = False
                                speed_val = 0
                                do_hop = (move_count % 12) in (0, 1)
                            elif move_phase == "CROUCH_SNEAK":
                                speed_val = 230
                                heading_rad = (heading_rad + zig_sign * 0.015) % (2.0 * math.pi)
                            elif move_phase == "SERPENTINE_WEAVE":
                                speed_val = 430
                                heading_rad = (heading_rad + math.sin(elapsed_s * 2.5) * 0.055) % (2.0 * math.pi)
                                do_hop = (move_count % 60) in (0, 1)
                            elif move_phase == "ZIGZAG_DASH":
                                speed_val = 450
                                heading_rad = (heading_rad + zig_sign * 0.06) % (2.0 * math.pi)
                                do_hop = (move_count % 45) in (0, 1)
                            else:
                                speed_val = 440
                                do_hop = (move_count % 64) in (0, 1)

                        if is_moving:
                            step_dist = float(speed_val) * (move_interval / 0.1)
                            bot_sx = max(-900_000, min(900_000, int(round(bot_sx + math.cos(heading_rad) * step_dist))))
                            bot_sz = max(-900_000, min(900_000, int(round(bot_sz + math.sin(heading_rad) * step_dist))))

                        # Continuously adapt bot_sy to local terrain height from S2C 2012 ground samples
                        est_y, nearest_ground = _estimate_ground_y(bot_sx, bot_sz, anchor_y)
                        if nearest_ground is not None:
                            diff_y = est_y - bot_sy
                            if abs(diff_y) > 40:
                                max_slew = 900 if diff_y > 0 else 450
                                bot_sy += max(-max_slew, min(max_slew, diff_y))
                            anchor_y = max(400, est_y)
                        else:
                            if move_phase in ("SAFE_ZONE_RUN", "DAMAGE_SAFE_ESCAPE"):
                                bot_sy = max(400, bot_sy, anchor_y)
                            else:
                                bot_sy = max(400, bot_sy)

                        if do_hop:
                            send_sy = bot_sy + 260
                            c2s_state = "jump"
                            c2s_vy = 220
                        else:
                            send_sy = bot_sy
                            c2s_state = "run" if is_moving else "idle"
                            c2s_vy = 0

                        match_ms = 10_000 + int(elapsed_s * 1000)
                        move_plain = build_c2s_move_2001(
                            bot_sx,
                            send_sy,
                            bot_sz,
                            heading_rad,
                            match_ms=match_ms,
                            entity_slot_id=active_slot,
                            speed=speed_val,
                            moving=is_moving,
                            step_seq=(76 + move_count) & 0x3FF,
                            move_state=c2s_state,
                            vy=c2s_vy,
                        )
                        udp_sock.send(build_udp_packet(2001, 0, 0, None, move_plain, key, mask, b0=0x66))
                        move_count += 1
                        last_move = now

            if lobby_sock is not None and (now - last_tcp_hb) >= 5.0:
                try:
                    lobby_sock.sendall(build_keepalive_frame())
                except Exception:
                    pass
                last_tcp_hb = now

            watch = [udp_sock] + ([lobby_sock] if lobby_sock is not None else [])
            rlist, _, _ = select.select(watch, [], [], 0.05)
            for s in rlist:
                if s is udp_sock:
                    try:
                        pkt = udp_sock.recv(8192)
                    except OSError:
                        pkt = b""
                    if not pkt:
                        continue
                    s2c_count += 1
                    last_s2c = time.time()
                    hdr, plain = decode_udp_s2c(pkt, key, mask)
                    if hdr:
                        cmd_num = int(hdr["cmd"])
                        if plain is not None:
                            if cmd_num == 2010:
                                hit = parse_s2c_damage_2010(plain, own_slot_id)
                                if hit is not None:
                                    atk_slot, dmg_amt = hit
                                    damage_hits += 1
                                    total_damage_taken += dmg_amt
                                    last_attacker_slot = atk_slot
                                    damage_evade_until = time.time() + 5.5
                                    if (time.time() - last_dmg_alert) >= 6.0:
                                        last_dmg_alert = time.time()
                                        msg = f"[UDP] Damage hit (-{dmg_amt} from slot={atk_slot}) -> sprinting to Safe Zone!"
                                        _write_log(log_path, msg)
                                        if notify_cb:
                                            notify_cb(f"🩸 Took damage (-{dmg_amt} HP, slot={atk_slot}) -> Sprinting toward Safe Zone!")
                            slot_id, own_pos, ents = parse_s2c_entities(cmd_num, plain)
                            if slot_id is not None:
                                first_latch = own_slot_id is None
                                own_slot_id = slot_id
                                if own_pos is not None:
                                    ox, oy, oz = own_pos
                                    dist_jump = math.hypot(ox - bot_sx, oz - bot_sz)
                                    if first_latch:
                                        bot_sx, bot_sy, bot_sz = ox, max(400, oy), oz
                                        if oy > 500_000:
                                            airborne_phase = "wait_island"
                                        elif oy >= 250_000:
                                            airborne_phase = "plane"
                                            plane_first_seen = None
                                            ground_grid.clear()
                                        else:
                                            airborne_phase = "ground"
                                            anchor_x, anchor_y, anchor_z = ox, max(400, oy), oz
                                        prev_s2c_own_pos = (ox, oy, oz)
                                        _write_log(
                                            log_path,
                                            f"[UDP] Spawn synced: slot={own_slot_id} signed_pos=({bot_sx}, {bot_sy}, {bot_sz})",
                                        )
                                    elif oy >= 250_000 and (
                                        airborne_phase in ("wait_spawn", "wait_island", "plane", "ground")
                                        or (airborne_phase in ("skydive", "parachute") and (last_s2c - skydive_started_at) >= 2.0 and oy >= 300_000)
                                    ):
                                        if oy <= 500_000 and airborne_phase != "plane":
                                            ground_grid.clear()
                                            tracked_entities.clear()
                                            zone_initialized = False
                                            plane_first_seen = (last_s2c - 5.5) if airborne_phase in ("skydive", "parachute") else None
                                            airborne_phase = "plane"
                                            _write_log(log_path, f"[UDP] Re-synced to plane xyz=({ox},{oy},{oz})")
                                        elif oy > 500_000:
                                            airborne_phase = "wait_island"
                                        bot_sx, bot_sy, bot_sz = ox, oy, oz
                                        prev_s2c_own_pos = (ox, oy, oz)
                                    elif airborne_phase in ("wait_spawn", "wait_island", "plane") and oy < 250_000:
                                        # Transitioned from Waiting Island / Plane directly to ground or drop
                                        bot_sx, bot_sy, bot_sz = ox, max(400, oy), oz
                                        if oy > 65_000:
                                            airborne_phase = "parachute"
                                        else:
                                            airborne_phase = "ground"
                                            anchor_x, anchor_y, anchor_z = ox, max(400, oy), oz
                                        prev_s2c_own_pos = (ox, oy, oz)
                                    elif airborne_phase in ("skydive", "parachute") and oy < 250_000:
                                        # Server updated/ejected/landed us during drop -> stay synced so we never freeze 200m off!
                                        if oy <= 65_000:
                                            bot_sx, bot_sy, bot_sz = ox, max(400, oy), oz
                                            airborne_phase = "ground"
                                            anchor_x, anchor_y, anchor_z = bot_sx, bot_sy, bot_sz
                                            _write_log(log_path, f"[UDP] Server landed sync: xyz=({bot_sx},{bot_sy},{bot_sz})")
                                        elif dist_jump > 10_000 or abs(oy - bot_sy) > 18_000:
                                            bot_sx, bot_sy, bot_sz = ox, max(400, oy), oz
                                        prev_s2c_own_pos = (ox, oy, oz)
                                    elif airborne_phase == "ground":
                                        server_stuck = (
                                            prev_s2c_own_pos is not None
                                            and math.hypot(ox - prev_s2c_own_pos[0], oz - prev_s2c_own_pos[2]) < 350.0
                                            and dist_jump > 1_200.0
                                        )
                                        if dist_jump > 15_000:
                                            # CS round respawn / server teleport
                                            bot_sx, bot_sy, bot_sz = ox, max(400, oy), oz
                                            anchor_x, anchor_y, anchor_z = ox, max(400, oy), oz
                                            zone_initialized = False
                                            tracked_entities.clear()
                                            locked_slot = None
                                            damage_evade_until = 0.0
                                            s2c_freeze_count = 0
                                            _write_log(log_path, f"[UDP] Teleport/Respawn sync: xyz=({bot_sx},{bot_sy},{bot_sz})")
                                        elif dist_jump > 4_000:
                                            # Server rubberband correction -> snap back & steer clear
                                            bot_sx, bot_sz = ox, oz
                                            if 300 <= oy <= 65_000:
                                                bot_sy = oy
                                                anchor_y = max(400, oy)
                                            anchor_x, anchor_z = ox, oz
                                            heading_rad = (heading_rad + random.choice((-1.0, 1.0)) * random.uniform(1.6, 2.7)) % (2.0 * math.pi)
                                            obstacle_turn_until = last_s2c + 2.5
                                            s2c_freeze_count = 0
                                            _write_log(log_path, f"[UDP] Server resync ({int(dist_jump)}u) -> turning around obstacle")
                                        elif server_stuck:
                                            s2c_freeze_count += 1
                                            if s2c_freeze_count >= 2:
                                                bot_sx, bot_sz = ox, oz
                                                if 300 <= oy <= 65_000:
                                                    bot_sy = oy
                                                    anchor_y = max(400, oy)
                                                heading_rad = (heading_rad + random.choice((-1.0, 1.0)) * random.uniform(1.8, 2.8)) % (2.0 * math.pi)
                                                obstacle_turn_until = last_s2c + 2.8
                                                s2c_freeze_count = 0
                                                _write_log(log_path, f"[UDP] Unfroze blocked pos ({ox},{bot_sy},{oz}) -> detouring")
                                        else:
                                            s2c_freeze_count = 0
                                            if oy > bot_sy + 600 and oy <= 65_000:
                                                # Only accept upward server ground correction; never let lag pull bot_sy underground!
                                                bot_sy = oy
                                                anchor_y = max(anchor_y, oy)
                                        prev_s2c_own_pos = (ox, oy, oz)
                                elif first_latch:
                                    _write_log(log_path, f"[UDP] Entity slot_id={own_slot_id} latched from S2C 2001")
                            for eslot, ex, ey, ez in ents:
                                if own_slot_id is not None and eslot == own_slot_id:
                                    continue
                                key_slot = eslot if eslot > 0 else 999
                                tracked_entities[key_slot] = (ex, ey, ez, last_s2c)
                                if 300 <= ey <= 65_000:
                                    ground_grid[(ex // 4000, ez // 4000)] = (ex, ey, ez, last_s2c)
                        if hdr.get("is_rudp") and hdr.get("sendOption") in (1, 2, 5) and hdr.get("orderId") is not None:
                            oid = int(hdr["orderId"])
                            seq_num = (oid >> 8) if ((oid & 0xFF) == 1 and (oid >> 8) > 0) else oid
                            ack_val = (seq_num + 1) & 0xFFFF
                            if ack_val > highest_ack or (highest_ack - ack_val) > 32768:
                                highest_ack = ack_val
                            udp_sock.send(
                                build_udp_packet(2, 0, 1, None, struct.pack("<H", highest_ack), key, mask, b0=0x60)
                            )
                            ack_count += 1
                elif lobby_sock is not None and s is lobby_sock:
                    try:
                        chunk = lobby_sock.recv(65536)
                        if chunk and lobby_reader is not None:
                            lobby_reader.feed(chunk)
                    except Exception:
                        pass

            if (now - last_stat) >= 5.0:
                elapsed = int(now - t_start)
                if state_cb:
                    state_cb({
                        "phase": "in_match",
                        "match_id": match_id,
                        "own_slot": own_slot_id,
                        "move_mode": move_phase,
                        "xyz": (bot_sx, bot_sy, bot_sz),
                        "zone": (int(zone_x), int(zone_z)),
                        "zone_dist": int(math.hypot(zone_x - bot_sx, zone_z - bot_sz)),
                        "entities": len(tracked_entities),
                        "locked_slot": locked_slot,
                        "damage_hits": damage_hits,
                        "damage_total": total_damage_taken,
                        "moves": move_count,
                        "s2c": s2c_count,
                    })
                if (now - last_stat) >= 10.0:
                    trk = (
                        f"mode={move_phase} | lock={locked_slot} | ents={len(tracked_entities)} "
                        f"| zone=({int(zone_x)},{int(zone_z)}) | dmg={damage_hits}({total_damage_taken})"
                    )
                    _write_log(
                        log_path,
                        f"[UDP] In-Match | t={elapsed}s | slot={own_slot_id} | xyz=({bot_sx},{bot_sy},{bot_sz}) | {trk} | moves={move_count} | s2c={s2c_count} | acks={ack_count}",
                    )
                    last_stat = now
    finally:
        try:
            udp_sock.close()
        except Exception:
            pass


# ── Logging & Session Loop ────────────────────────────────────────────────────
def _write_log(log_path: str, msg: str) -> None:
    ts = datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M:%S UTC")
    line = f"[{ts}] {msg}"
    print(line, flush=True)
    if log_path:
        try:
            with open(log_path, "a", encoding="utf-8") as lf:
                lf.write(line + "\n")
        except Exception:
            pass


def _json_default(obj: Any) -> Any:
    if isinstance(obj, (bytes, bytearray)):
        return obj.hex()
    return str(obj)


def _save_session_json(
    out_path: str,
    sess: AuthSession,
    squad_info: Optional[Dict[str, Any]],
    events: List[Dict[str, Any]],
) -> None:
    out_data = {
        "account_id": sess.account_id,
        "region": sess.region,
        "team_code": (squad_info or {}).get("team_code", ""),
        "lobby_tcp": sess.lobby_tcp,
        "chat_tcp": sess.chat_tcp,
        "squad_info": squad_info,
        "events": events,
    }
    try:
        with open(out_path, "w", encoding="utf-8") as f:
            json.dump(out_data, f, indent=2, ensure_ascii=False, default=_json_default)
    except Exception:
        pass


def create_squad_and_get_team_code(
    lobby_sock: socket.socket,
    lobby_reader: TcpFrameReader,
    sess: AuthSession,
    squad_mode: int = 3,
    wait_sec: float = 10.0,
    mode_byte: int = 1,
    sub_mode: int = 1,
) -> Tuple[Optional[Dict[str, Any]], List[Dict[str, Any]]]:
    key, iv = sess.session_blob_f22, sess.session_blob_f23
    pkt_05_create = build_encrypted_c2s_frame(
        0x05,
        build_squad_create_pb(mode_byte=mode_byte, squad_mode=squad_mode, sub_mode=sub_mode),
        key,
        iv,
    )
    lobby_sock.sendall(pkt_05_create)

    seen: List[Dict[str, Any]] = []
    deadline = time.time() + wait_sec
    while time.time() < deadline:
        frames = recv_frames(lobby_sock, lobby_reader, timeout=min(2.5, deadline - time.time()))
        seen.extend(frames)
        for fr in frames:
            sq = fr.get("squad")
            if sq and sq.get("team_code"):
                return sq, seen
    return None, seen


def run_squad_and_match_loop(
    lobby_sock: socket.socket,
    lobby_reader: TcpFrameReader,
    chat_sock: Optional[socket.socket],
    chat_reader: Optional[TcpFrameReader],
    sess: AuthSession,
    squad_info: Dict[str, Any],
    out_path: str,
    log_path: str,
    code_path: str = "team_code.txt",
    squad_mode: int = 3,
    auto_start: bool = True,
    min_players: int = 2,
    start_delay: float = 2.5,
    mode_key: str = "br",
    duration_sec: float = 0.0,
    match_duration: float = 0.0,
    heartbeat_interval: float = 5.0,
    move_hz: float = 10.0,
    stop_event: Optional[threading.Event] = None,
    cmd_queue: Optional["queue.Queue[Tuple[str, Any]]"] = None,
    damage_escape: bool = True,
    state_cb: Optional[Callable[[Dict[str, Any]], None]] = None,
    notify_cb: Optional[Callable[[str], None]] = None,
) -> Tuple[List[Dict[str, Any]], socket.socket, Optional[socket.socket]]:
    events: List[Dict[str, Any]] = []
    t_start = time.time()
    last_hb = t_start
    last_mrpcs = t_start
    key, iv = sess.session_blob_f22, sess.session_blob_f23
    active_mode_key = mode_key if mode_key in MATCH_MODE_PRESETS else "br"
    mode_byte, sub_mode, queue_type, mode_label = MATCH_MODE_PRESETS[active_mode_key]
    mrpcs_hello = bytes.fromhex(OB55_1D19_HELLO_HEX)

    match_started_at: Optional[float] = None
    queue_entered_at: Optional[float] = None
    join_detected_at: Optional[float] = None
    teammate_ids: List[int] = []
    member_names: List[str] = []
    retry_sent = False
    fallback_classic_sent = False
    reconnect_tries = 0

    bot_level = 0
    for _m in squad_info.get("members", []) or []:
        if int(_m.get("account_id") or 0) == sess.account_id and _m.get("level"):
            bot_level = int(_m["level"])

    def _push_lobby_state(phase_name: str = "lobby") -> None:
        if state_cb:
            patch: Dict[str, Any] = {
                "phase": phase_name,
                "team_code": squad_info.get("team_code", ""),
                "mode": active_mode_key,
                "auto_start": auto_start,
                "damage_escape": damage_escape,
                "members": list(member_names),
                "teammates": len(teammate_ids),
                "queue": queue_entered_at is not None,
            }
            if bot_level > 0:
                patch["bot_level"] = bot_level
            state_cb(patch)

    def _send_auto_match_start() -> None:
        if teammate_ids or min_players >= 2:
            _write_log(
                log_path,
                f"[AUTO-START] Squad ready ({1 + len(teammate_ids)} players)! Starting {mode_label} WITH SQUAD (0x0519 sub=72 -> sub=9) ...",
            )
            pkt_sync = build_squad_ready_sync_frame(sess.account_id, key, iv)
            pkt_start = build_encrypted_c2s_frame(
                0x05,
                build_squad_match_start_pb(sess.account_id, sess.region or COUNTRY_CODE),
                key,
                iv,
            )
            lobby_sock.sendall(pkt_sync)
            time.sleep(0.05)
            lobby_sock.sendall(pkt_start)
        else:
            _write_log(
                log_path,
                f"[AUTO-START] Starting Solo {mode_label} (0x0319 sub=1, m={mode_byte}/s={sub_mode}/q={queue_type}) ...",
            )
            lobby_sock.sendall(
                build_encrypted_c2s_frame(
                    0x03, build_match_start_pb(mode_byte, sub_mode, queue_type), key, iv
                )
            )

    _write_log(
        log_path,
        f"Bot ONLINE | UID={sess.account_id} | TEAM_CODE={squad_info.get('team_code')} | "
        f"Auto-Start={'ON' if auto_start else 'OFF'} ({mode_label}) — join via Team Code!",
    )
    _push_lobby_state("lobby")

    try:
        while True:
            if stop_event is not None and stop_event.is_set():
                _write_log(log_path, "[LOBBY] Stop requested — leaving squad cleanly.")
                break

            if cmd_queue is not None:
                while True:
                    try:
                        cmd_name, cmd_val = cmd_queue.get_nowait()
                    except queue.Empty:
                        break
                    if cmd_name == "start_match":
                        try:
                            _send_auto_match_start()
                            match_started_at = time.time()
                            if notify_cb:
                                notify_cb(f"⚔️ Match start request sent ({mode_label})!")
                        except Exception as exc:
                            _write_log(log_path, f"[CMD] start_match failed: {exc}")
                    elif cmd_name == "cancel_match":
                        try:
                            lobby_sock.sendall(build_encrypted_c2s_frame(0x03, pb_varint(1, 2), key, iv))
                            match_started_at = None
                            queue_entered_at = None
                            _push_lobby_state("lobby")
                            if notify_cb:
                                notify_cb("❌ Matchmaking cancelled.")
                        except Exception as exc:
                            _write_log(log_path, f"[CMD] cancel_match failed: {exc}")
                    elif cmd_name == "new_team":
                        try:
                            lobby_sock.sendall(build_leave_squad_frame(sess.account_id, key, iv))
                            time.sleep(0.3)
                            sq_m, sq_s = (11, 43) if active_mode_key == "cs" else (1, 1)
                            new_sq, _ = create_squad_and_get_team_code(
                                lobby_sock, lobby_reader, sess, squad_mode=squad_mode, mode_byte=sq_m, sub_mode=sq_s
                            )
                            if not new_sq and (sq_m, sq_s) != (1, 1):
                                new_sq, _ = create_squad_and_get_team_code(
                                    lobby_sock, lobby_reader, sess, squad_mode=squad_mode, mode_byte=1, sub_mode=1
                                )
                            if new_sq and new_sq.get("team_code"):
                                squad_info = new_sq
                                tcode = new_sq["team_code"]
                                join_detected_at = None
                                match_started_at = None
                                queue_entered_at = None
                                teammate_ids = []
                                member_names = []
                                _write_log(log_path, f"[NEW TEAM] TEAM CODE: {tcode}")
                                if code_path:
                                    try:
                                        open(code_path, "w", encoding="utf-8").write(f"{tcode}\n")
                                    except Exception:
                                        pass
                                for _m in members:
                                    if int(_m.get("account_id") or 0) == sess.account_id and _m.get("level"):
                                        bot_level = int(_m["level"])
                                _push_lobby_state("lobby")
                                if notify_cb:
                                    notify_cb(f"🔁 New Team Code: `{tcode}`")
                        except Exception as exc:
                            _write_log(log_path, f"[CMD] new_team failed: {exc}")
                    elif cmd_name == "set_auto_start":
                        auto_start = bool(cmd_val)
                        _push_lobby_state("lobby")
                    elif cmd_name == "set_damage_escape":
                        damage_escape = bool(cmd_val)
                        _push_lobby_state("lobby")
                    elif cmd_name == "set_mode" and str(cmd_val) in MATCH_MODE_PRESETS:
                        active_mode_key = str(cmd_val)
                        mode_byte, sub_mode, queue_type, mode_label = MATCH_MODE_PRESETS[active_mode_key]
                        _push_lobby_state("lobby")

            now = time.time()
            if duration_sec > 0 and (now - t_start) >= duration_sec:
                _write_log(log_path, f"Duration {duration_sec}s reached. Leaving squad...")
                break

            if (
                auto_start
                and join_detected_at is not None
                and match_started_at is None
                and (now - join_detected_at) >= start_delay
            ):
                _send_auto_match_start()
                match_started_at = now
                if notify_cb:
                    notify_cb(f"⚡ Player joined! Auto-starting match ({mode_label})...")

            if (
                auto_start
                and match_started_at is not None
                and queue_entered_at is None
                and not retry_sent
                and (now - match_started_at) >= 15.0
            ):
                _write_log(log_path, "[AUTO-START] No QUEUE_ENTERED after 15s — retrying Squad Match Start (0x0519 sub=9) ...")
                _send_auto_match_start()
                retry_sent = True

            if (now - last_hb) >= heartbeat_interval:
                try:
                    lobby_sock.sendall(build_keepalive_frame())
                except Exception:
                    pass
                if chat_sock is not None:
                    try:
                        chat_sock.sendall(build_keepalive_frame())
                    except Exception:
                        try:
                            chat_sock.close()
                        except Exception:
                            pass
                        chat_sock = None
                        chat_reader = None
                last_hb = now

            if (now - last_mrpcs) >= 12.0:
                try:
                    lobby_sock.sendall(build_encrypted_c2s_frame(0x1D, mrpcs_hello, key, iv))
                    lobby_sock.sendall(build_heartbeat_1d_frame(key, iv))
                except Exception:
                    pass
                last_mrpcs = now

            watch = [lobby_sock] + ([chat_sock] if chat_sock is not None else [])
            rlist, _, _ = select.select(watch, [], [], 0.5)
            for s in rlist:
                try:
                    chunk = s.recv(65536)
                except OSError:
                    chunk = b""

                if not chunk:
                    if s is chat_sock:
                        _write_log(log_path, "[CHAT] Chat socket closed by server (Lobby stays ONLINE!).")
                        try:
                            chat_sock.close()
                        except Exception:
                            pass
                        chat_sock = None
                        chat_reader = None
                        continue

                    reconnect_tries += 1
                    if reconnect_tries > 5:
                        raise ConnectionError("Lobby TCP disconnected after 5 reconnect attempts")
                    _write_log(log_path, f"[LOBBY] Server closed Lobby TCP — reconnecting ({reconnect_tries}/5) ...")
                    try:
                        lobby_sock.close()
                    except Exception:
                        pass
                    time.sleep(2.0)
                    lobby_sock, lobby_reader, new_chat, new_creader = connect_lobby_and_chat(
                        sess, connect_chat=(chat_sock is not None)
                    )
                    if new_chat is not None:
                        chat_sock, chat_reader = new_chat, new_creader
                    sq_m, sq_s = (11, 43) if active_mode_key == "cs" else (1, 1)
                    new_sq, _ = create_squad_and_get_team_code(
                        lobby_sock, lobby_reader, sess, squad_mode=squad_mode, mode_byte=sq_m, sub_mode=sq_s
                    )
                    if not new_sq and (sq_m, sq_s) != (1, 1):
                        new_sq, _ = create_squad_and_get_team_code(
                            lobby_sock, lobby_reader, sess, squad_mode=squad_mode, mode_byte=1, sub_mode=1
                        )
                    if new_sq and new_sq.get("team_code"):
                        squad_info = new_sq
                        tcode = new_sq["team_code"]
                        _write_log(log_path, f"[RECONNECTED] New TEAM CODE: {tcode}")
                        if code_path:
                            try:
                                open(code_path, "w", encoding="utf-8").write(f"{tcode}\n")
                            except Exception:
                                pass
                        _save_session_json(out_path, sess, squad_info, events)
                        if notify_cb:
                            notify_cb(f"🔄 Lobby reconnected! New Team Code: `{tcode}`")
                    join_detected_at = None
                    match_started_at = None
                    queue_entered_at = None
                    teammate_ids = []
                    member_names = []
                    retry_sent = False
                    _push_lobby_state("lobby")
                    break

                if s is lobby_sock:
                    reconnect_tries = 0
                    for fr in lobby_reader.feed(chunk):
                        sq = fr.get("squad")
                        if sq:
                            events.append(sq)
                            ev = sq.get("event")
                            members = sq.get("members", [])
                            if members:
                                teammate_ids = sorted({
                                    int(m["account_id"])
                                    for m in members
                                    if m.get("account_id") and int(m["account_id"]) != sess.account_id
                                })
                                member_names = [
                                    f"{m.get('nickname') or m.get('account_id')} (Lv.{m.get('level', 0)})"
                                    for m in members
                                ]
                                _write_log(
                                    log_path,
                                    f"{ev} [sub={sq.get('sub')}] Members ({len(member_names)}): " + ", ".join(member_names),
                                )
                                for _m in members:
                                    if int(_m.get("account_id") or 0) == sess.account_id and _m.get("level"):
                                        bot_level = int(_m["level"])
                                _push_lobby_state("lobby")
                                has_other = bool(teammate_ids)
                                if auto_start and join_detected_at is None and (
                                    len(members) >= min_players or has_other
                                ):
                                    join_detected_at = time.time()
                                    _write_log(
                                        log_path,
                                        f"[!] Teammate detected! Auto-starting squad match in {start_delay:.1f}s ...",
                                    )
                            elif ev == "SQUAD_LEFT":
                                _write_log(log_path, "SQUAD_LEFT notification received.")
                            elif ev == "SQUAD_ERROR":
                                _write_log(log_path, f"[SQUAD] Server notice error_code={sq.get('error_code')} (sub={sq.get('sub')})")
                            _save_session_json(out_path, sess, squad_info, events)

                        mt = fr.get("match")
                        if mt:
                            events.append(mt)
                            mev = mt.get("event")
                            if mev == "QUEUE_ENTERED":
                                queue_entered_at = time.time()
                                _write_log(
                                    log_path,
                                    f"[MATCH] Squad entered matchmaking queue! (m={mt.get('mode_byte')}/s={mt.get('sub_mode')}/q={mt.get('queue_type')}) Waiting for MATCH_FOUND ...",
                                )
                                _push_lobby_state("queue")
                            elif mev in ("QUEUE_REJECTED_14", "MATCH_ERROR"):
                                queue_entered_at = None
                                err_c = mt.get("error_code", mt.get("sub"))
                                _write_log(log_path, f"[MATCH] Server notice {mev} (code={err_c})")
                                for _m in members:
                                    if int(_m.get("account_id") or 0) == sess.account_id and _m.get("level"):
                                        bot_level = int(_m["level"])
                                _push_lobby_state("lobby")
                                if auto_start and not fallback_classic_sent:
                                    fallback_classic_sent = True
                                    if not teammate_ids and min_players <= 1:
                                        active_mode_key = "classic"
                                        mode_byte, sub_mode, queue_type, mode_label = MATCH_MODE_PRESETS["classic"]
                                    _write_log(log_path, "[AUTO-START] Retrying squad match start ...")
                                    _send_auto_match_start()
                                    match_started_at = time.time()
                            elif mev == "MATCH_FOUND" and mt.get("udp_server") and mt.get("udp_key_hex"):
                                mt["teammate_ids"] = list(teammate_ids)
                                _write_log(
                                    log_path,
                                    f"[MATCH FOUND] id={mt['match_id']} | udp={mt['udp_server']} | mask={mt['mask']} | mates={teammate_ids}",
                                )
                                _save_session_json(out_path, sess, squad_info, events)
                                if state_cb:
                                    state_cb({"event_match_started": True})
                                if notify_cb:
                                    notify_cb(
                                        f"🎮 Match Found! (`{mt['match_id']}`)\n"
                                        f"Connected to UDP match server — live movement & Safe Zone escape active."
                                    )
                                run_udp_match_companion(
                                    sess,
                                    mt,
                                    log_path=log_path,
                                    match_duration=match_duration,
                                    lobby_sock=lobby_sock,
                                    lobby_reader=lobby_reader,
                                    move_hz=move_hz,
                                    stop_event=stop_event,
                                    damage_escape=damage_escape,
                                    state_cb=state_cb,
                                    notify_cb=notify_cb,
                                )
                                return events, lobby_sock, chat_sock
                elif chat_sock is not None and chat_reader is not None:
                    chat_reader.feed(chunk)
    except KeyboardInterrupt:
        _write_log(log_path, "Interrupted by user. Leaving squad cleanly...")

    return events, lobby_sock, chat_sock


# ── Discord Bot Controller (Pure stdlib WebSocket + REST v10, Admin-Only) ────
class _SimpleWSClient:
    """Minimal pure-stdlib RFC 6455 WebSocket client over TLS."""

    def __init__(self, url: str, timeout: float = 15.0) -> None:
        parsed = urllib.parse.urlparse(url)
        host = parsed.hostname or "gateway.discord.gg"
        port = parsed.port or (443 if parsed.scheme == "wss" else 80)
        path = parsed.path or "/"
        if parsed.query:
            path = f"{path}?{parsed.query}"

        raw_sock = socket.create_connection((host, port), timeout=timeout)
        if parsed.scheme == "wss":
            ctx = ssl.create_default_context()
            self.sock: Union[socket.socket, ssl.SSLSocket] = ctx.wrap_socket(raw_sock, server_hostname=host)
        else:
            self.sock = raw_sock
        self.sock.settimeout(timeout)
        self._send_lock = threading.Lock()
        self._closed = False

        ws_key = base64.b64encode(os.urandom(16)).decode("ascii")
        req = (
            f"GET {path} HTTP/1.1\r\n"
            f"Host: {host}\r\n"
            f"Upgrade: websocket\r\n"
            f"Connection: Upgrade\r\n"
            f"Sec-WebSocket-Key: {ws_key}\r\n"
            f"Sec-WebSocket-Version: 13\r\n"
            f"User-Agent: DiscordBot (https://discord.com, 10)\r\n\r\n"
        )
        self.sock.sendall(req.encode("ascii"))

        buf = b""
        while b"\r\n\r\n" not in buf:
            chunk = self.sock.recv(4096)
            if not chunk:
                raise ConnectionError("WebSocket handshake closed early")
            buf += chunk
        header_end = buf.index(b"\r\n\r\n")
        header_txt = buf[:header_end].decode("latin-1", "replace")
        if " 101 " not in header_txt.splitlines()[0]:
            raise ConnectionError(f"WebSocket upgrade failed: {header_txt.splitlines()[0]}")
        self._rx_buf = bytearray(buf[header_end + 4 :])

    def _recv_exact(self, n: int, timeout: float) -> bytes:
        self.sock.settimeout(timeout)
        while len(self._rx_buf) < n:
            chunk = self.sock.recv(max(4096, n - len(self._rx_buf)))
            if not chunk:
                raise EOFError("WebSocket EOF")
            self._rx_buf.extend(chunk)
        out = bytes(self._rx_buf[:n])
        del self._rx_buf[:n]
        return out

    def _send_frame(self, opcode: int, payload: bytes) -> None:
        if self._closed:
            return
        mask = os.urandom(4)
        ln = len(payload)
        hdr = bytearray([0x80 | (opcode & 0x0F)])
        if ln < 126:
            hdr.append(0x80 | ln)
        elif ln < 65536:
            hdr.append(0x80 | 126)
            hdr.extend(struct.pack("!H", ln))
        else:
            hdr.append(0x80 | 127)
            hdr.extend(struct.pack("!Q", ln))
        hdr.extend(mask)
        masked = bytes(b ^ mask[i & 3] for i, b in enumerate(payload))
        with self._send_lock:
            self.sock.sendall(bytes(hdr) + masked)

    def send_text(self, text: str) -> None:
        self._send_frame(0x1, text.encode("utf-8"))

    def send_pong(self, payload: bytes = b"") -> None:
        self._send_frame(0xA, payload[:125])

    def close(self, code: int = 1000) -> None:
        if not self._closed:
            try:
                self._send_frame(0x8, struct.pack("!H", code))
            except Exception:
                pass
            self._closed = True
        try:
            self.sock.close()
        except Exception:
            pass

    def recv_message(self, timeout: float = 45.0) -> Optional[Tuple[int, bytes]]:
        fragments = bytearray()
        frag_opcode = 0
        while True:
            try:
                b0, b1 = self._recv_exact(2, timeout)
            except (socket.timeout, TimeoutError, ssl.SSLWantReadError):
                if not fragments:
                    return None
                continue
            fin = bool(b0 & 0x80)
            opcode = b0 & 0x0F
            masked = bool(b1 & 0x80)
            ln = b1 & 0x7F
            if ln == 126:
                (ln,) = struct.unpack("!H", self._recv_exact(2, timeout))
            elif ln == 127:
                (ln,) = struct.unpack("!Q", self._recv_exact(8, timeout))
            mask_key = self._recv_exact(4, timeout) if masked else b""
            payload = self._recv_exact(ln, timeout) if ln else b""
            if masked:
                payload = bytes(b ^ mask_key[i & 3] for i, b in enumerate(payload))

            if opcode == 0x9:  # Ping
                self.send_pong(payload)
                continue
            if opcode == 0xA:  # Pong
                continue
            if opcode == 0x8:  # Close
                return 0x8, payload

            if opcode != 0x0:
                frag_opcode = opcode
                fragments = bytearray(payload)
            else:
                fragments.extend(payload)

            if fin:
                return frag_opcode, bytes(fragments)


class DiscordBotController:
    def __init__(
        self,
        discord_token: str,
        admin_id: str,
        ff_uid: str,
        ff_pass: str,
        ff_nickname: str = "",
        bot_level: int = 0,
        matches_played: int = 0,
        channel_id: str = "",
        mode_key: str = "br",
        squad_mode: int = 3,
        min_players: int = 2,
        start_delay: float = 2.5,
        move_hz: float = 10.0,
        auto_start: bool = True,
        damage_escape: bool = True,
        cache_file: str = "team_login_cache.json",
        log_path: str = "team_bot.log",
        out_path: str = "team_code_session.json",
        code_path: str = "team_code.txt",
        discord_config_path: str = "discord_config.json",
        no_chat: bool = False,
    ) -> None:
        self.discord_token = discord_token.strip()
        self.admin_id = str(admin_id).strip()
        self.channel_id = str(channel_id).strip()
        self.api_base = "https://discord.com/api/v10"
        self.discord_config_path = discord_config_path

        self.ff_uid = ff_uid.strip()
        self.ff_pass = ff_pass.strip()
        self.ff_nickname = ff_nickname.strip() or self._resolve_guest_nickname(self.ff_uid)
        if not self.ff_uid or not self.ff_pass:
            self._auto_load_from_created_accounts(save=False)
        self.mode_key = mode_key if mode_key in MATCH_MODE_PRESETS else "br"
        self.squad_mode = squad_mode
        self.min_players = min_players
        self.start_delay = start_delay
        self.move_hz = move_hz
        self.auto_start = auto_start
        self.damage_escape = damage_escape
        self.cache_file = cache_file
        self.log_path = log_path
        self.out_path = out_path
        self.code_path = code_path
        self.no_chat = no_chat

        self._lock = threading.Lock()
        self._like_api_lock = threading.Lock()
        self._like_api_proc: Optional[subprocess.Popen] = None
        self._spam_api_lock = threading.Lock()
        self._spam_api_proc: Optional[subprocess.Popen] = None
        self._guest_loop_stop = threading.Event()
        self._guest_loop_running = False
        self._worker: Optional[threading.Thread] = None
        self._stop_event: Optional[threading.Event] = None
        self._awaiting_uid: bool = False
        self._cmd_queue: "queue.Queue[Tuple[str, Any]]" = queue.Queue()
        _sync_accounts_to_like_txt()
        threading.Thread(target=self._ensure_like_api_running, daemon=True).start()
        self._dm_channel_id: str = ""
        self._app_id: str = ""
        self._state: Dict[str, Any] = {
            "phase": "idle",
            "team_code": "",
            "mode": self.mode_key,
            "auto_start": self.auto_start,
            "damage_escape": self.damage_escape,
            "members": [],
            "move_mode": "-",
            "zone_dist": 0,
            "damage_hits": 0,
            "damage_total": 0,
            "moves": 0,
            "bot_level": max(0, int(bot_level)),
            "matches_played": max(0, int(matches_played)),
            "last_error": "",
        }

    def _discord_call(
        self,
        method: str,
        path: str,
        payload: Optional[Dict[str, Any]] = None,
        timeout: float = 15.0,
    ) -> Optional[Any]:
        url = f"{self.api_base}{path}"
        body = json.dumps(payload).encode("utf-8") if payload is not None else None
        headers = {
            "Authorization": f"Bot {self.discord_token}",
            "User-Agent": "DiscordBot (https://discord.com, 10)",
            "Content-Type": "application/json",
        }
        for _ in range(2):
            req = urllib.request.Request(url, data=body, headers=headers, method=method)
            try:
                with urllib.request.urlopen(req, timeout=timeout) as resp:
                    raw = resp.read()
                    if not raw:
                        return {}
                    return json.loads(raw.decode("utf-8", "replace"))
            except urllib.error.HTTPError as exc:
                raw_err = exc.read().decode("utf-8", "replace")
                if exc.code == 429:
                    try:
                        retry_after = float(json.loads(raw_err).get("retry_after", 1.0))
                    except Exception:
                        retry_after = 1.0
                    time.sleep(min(retry_after + 0.2, 5.0))
                    continue
                _write_log(self.log_path, f"[DC] {method} {path} HTTP {exc.code}: {raw_err[:240]}")
                return None
            except Exception as exc:
                _write_log(self.log_path, f"[DC] {method} {path} error: {exc}")
                return None
        return None

    def _get_target_channel(self) -> str:
        if self.channel_id:
            return self.channel_id
        if self._dm_channel_id:
            return self._dm_channel_id
        if self.admin_id:
            res = self._discord_call("POST", "/users/@me/channels", {"recipient_id": self.admin_id})
            if isinstance(res, dict) and res.get("id"):
                self._dm_channel_id = str(res["id"])
                return self._dm_channel_id
        return ""

    def _components(self) -> List[Dict[str, Any]]:
        return [
            {
                "type": 1,
                "components": [
                    {"type": 2, "style": 3, "label": "🆕 Create Guest", "custom_id": "create_guest"},
                    {"type": 2, "style": 4, "label": "⏹️ Stop Create", "custom_id": "stop_create_guest"},
                    {"type": 2, "style": 1, "label": "❤️ Send Likes", "custom_id": "send_like"},
                    {"type": 2, "style": 2, "label": "👁️ Send Visits", "custom_id": "send_visit"},
                    {"type": 2, "style": 4, "label": "🚀 Streamer Spam", "custom_id": "streamer_spam"},
                ],
            },
        ]

    def _build_embed(
        self,
        title: str,
        description: str = "",
        color: int = 0x5865F2,
        fields: Optional[List[Dict[str, Any]]] = None,
        footer: str = "Free Fire OB56 • Discord Controller",
    ) -> Dict[str, Any]:
        embed: Dict[str, Any] = {
            "title": title[:256],
            "color": color,
            "timestamp": datetime.now(tz=timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
            "footer": {"text": footer},
        }
        if description:
            embed["description"] = description[:4000]
        if fields:
            embed["fields"] = fields[:25]
        return embed

    def _status_embed(self, banner: str = "") -> Dict[str, Any]:
        with self._lock:
            uid = self.ff_uid

        saved = _load_saved_guest_accounts()
        next_nick = self._next_voira_nickname(saved)
        nick = self.ff_nickname or self._resolve_guest_nickname(uid)
        uid_disp = f"`{uid}`" if uid else "`None yet`"
        nick_disp = f"`{nick}`" if nick else "`-`"

        fields: List[Dict[str, Any]] = [
            {"name": "🆕 Next Serial Name", "value": f"`{next_nick}`", "inline": True},
            {"name": "📝 Default Bio", "value": "`[b][c][FF0000]IG: osthir.fapor`", "inline": True},
            {"name": "📦 Total Created", "value": f"`{len(saved)}`", "inline": True},
            {"name": "🔑 Latest UID", "value": uid_disp, "inline": True},
            {"name": "🏷️ Latest Name (Copy)", "value": nick_disp, "inline": True},
        ]
        return self._build_embed(
            title="🤖 Free Fire • Guest Account Creator",
            description=banner or "Click **🆕 Create Guest** below (or use `/createguest`) to create a new account.",
            color=0x57F287,
            fields=fields,
        )

    def _make_embed_for_text(self, text: str, title: Optional[str] = None) -> Dict[str, Any]:
        t = text.strip()
        color = 0x5865F2
        auto_title = "📢 Bot Notification"
        if t.startswith(("✅", "🚀")):
            color = 0x57F287
            auto_title = "✅ Success" if t.startswith("✅") else "🚀 Starting Bot"
        elif t.startswith(("❌", "⛔")):
            color = 0xED4245
            auto_title = "❌ Error" if t.startswith("❌") else "⛔ Access Denied"
        elif t.startswith(("⚠️", "⏹")):
            color = 0xFEE75C
            auto_title = "⚠️ Notice" if t.startswith("⚠️") else "⏹ Stopped"
        elif t.startswith("📜"):
            color = 0x2B2D31
            auto_title = "📜 Recent Logs"
        elif t.startswith(("🎮", "⚡", "🛡️", "🔁", "⚔️", "🔑", "ℹ️")):
            color = 0x5865F2
            auto_title = "🎛️ Bot Update"
        return self._build_embed(title=title or auto_title, description=t, color=color)

    def format_status(self) -> str:
        with self._lock:
            st = dict(self._state)
            running = self._worker is not None and self._worker.is_alive()
            uid = self.ff_uid
            mode = self.mode_key.upper()
            auto_on = self.auto_start
            dmg_on = self.damage_escape

        phase = st.get("phase", "idle")
        tcode = st.get("team_code") or "-"
        members = st.get("members") or []
        uid_disp = uid if uid else "Not Set (Click 🔑 Set Guest ID)"
        lines = [
            "🤖 **Free Fire OB56 Discord Bot**",
            f"• Status: `{'ONLINE (' + phase + ')' if running else 'IDLE'}`",
            f"• Guest UID: `{uid_disp}` | Mode: `{mode}`",
            f"• Level: `Lv. {st.get('bot_level', 0) or '-'}` | Matches Played: `{st.get('matches_played', 0)}`",
            f"• Team Code: `{tcode}`",
            f"• Auto-Start: `{'ON' if auto_on else 'OFF'}` | Dmg->Zone: `{'ON' if dmg_on else 'OFF'}`",
        ]
        if members:
            lines.append(f"• Squad ({len(members)}): " + ", ".join(str(m) for m in members[:4]))
        if phase == "in_match":
            lines.extend([
                f"• Move Style: `{st.get('move_mode', '-')}` | Moves: `{st.get('moves', 0)}`",
                f"• SafeZone Dist: `{st.get('zone_dist', 0)}` | Entities: `{st.get('entities', 0)}`",
                f"• Damage Hits: `{st.get('damage_hits', 0)}` (`-{st.get('damage_total', 0)} HP`)",
            ])
        if st.get("last_error"):
            lines.append(f"• Last Error: `{st['last_error']}`")
        if failure:
            lines.append(f"⚠️ Stopped after {len(created)}/{n}; reason: `{failure[:500]}`. Wait and retry the remaining accounts.")
        return "\n".join(lines)

    def _get_dm_channel(self) -> str:
        if self._dm_channel_id:
            return self._dm_channel_id
        if self.admin_id:
            res = self._discord_call("POST", "/users/@me/channels", {"recipient_id": self.admin_id})
            if isinstance(res, dict) and res.get("id"):
                self._dm_channel_id = str(res["id"])
                return self._dm_channel_id
        return ""

    def send_admin(
        self,
        text: str,
        with_components: bool = False,
        channel_id: Optional[str] = None,
        embed: Optional[Dict[str, Any]] = None,
    ) -> None:
        target_ch = channel_id or self._get_target_channel()
        if not target_ch:
            return
        use_embed = embed or self._make_embed_for_text(text)
        payload: Dict[str, Any] = {"embeds": [use_embed]}
        if with_components:
            payload["components"] = self._components()
        res = self._discord_call("POST", f"/channels/{target_ch}/messages", payload, timeout=15.0)
        if res is None and not channel_id and self.channel_id and target_ch == self.channel_id:
            dm_ch = self._get_dm_channel()
            if dm_ch and dm_ch != target_ch:
                self._discord_call("POST", f"/channels/{dm_ch}/messages", payload, timeout=15.0)

    def _update_state(self, patch: Dict[str, Any]) -> None:
        save_needed = False
        with self._lock:
            if patch.pop("event_match_started", False):
                self._state["matches_played"] = int(self._state.get("matches_played", 0)) + 1
                save_needed = True
            if "bot_level" in patch and int(patch["bot_level"] or 0) != int(self._state.get("bot_level", 0)):
                save_needed = True
            self._state.update(patch)
        if save_needed:
            self._save_discord_config()

    @staticmethod
    def _format_voira_serial(num: int) -> str:
        sup_map = str.maketrans("0123456789", "⁰¹²³⁴⁵⁶⁷⁸⁹")
        num_str = f"{max(1, int(num)):02d}".translate(sup_map)
        prefix = "VOIRA_DIBO"[: max(1, 12 - len(num_str))]
        return prefix + num_str

    @classmethod
    def _next_voira_num(cls, existing: List[Dict[str, Any]]) -> int:
        rev_map = str.maketrans("⁰¹²³⁴⁵⁶⁷⁸⁹", "0123456789")
        max_num = 0
        for acc in existing:
            if not isinstance(acc, dict):
                continue
            nick = str(acc.get("nickname", "")).strip()
            if nick.startswith("VOIRA_D"):
                tail = nick[len("VOIRA_D"):].translate(rev_map)
                digits = "".join(ch for ch in tail if ch.isdigit())
                if digits:
                    max_num = max(max_num, int(digits))
        return max_num + 1

    @classmethod
    def _next_voira_nickname(cls, existing: List[Dict[str, Any]]) -> str:
        return cls._format_voira_serial(cls._next_voira_num(existing))

    @staticmethod
    def _update_guest_bio(uid: str, password: str, bio: str = "[b][c][FF0000]IG: osthir.fapor") -> Tuple[bool, str]:
        try:
            sess = login_account(uid, password, cache_path="", fresh_login=True)
            if not sess.server_url or not sess.jwt_token:
                return False, "missing server_url/jwt"
            pb = b"".join([pb_varint(2, 1), pb_str(8, bio), pb_varint(9, 1)])
            st, raw = _http_post(
                f"{sess.server_url.rstrip('/')}/UpdateSocialBasicInfo",
                aes_encrypt_cbc(pb),
                unity_headers(sess.jwt_token),
            )
            if st == 200:
                return True, f"HTTP 200 ({len(raw)}B)"
            return False, f"HTTP {st}"
        except Exception as exc:
            return False, str(exc)

    def _ensure_streamer_spam_running(self, port: int = 8090, timeout_sec: float = 10.0) -> bool:
        def _is_port_open() -> bool:
            try:
                with socket.create_connection(("127.0.0.1", port), timeout=0.5):
                    return True
            except OSError:
                return False

        if _is_port_open():
            return True

        with self._spam_api_lock:
            if _is_port_open():
                return True
            base_dir = os.path.dirname(os.path.abspath(__file__))
            spam_dir = os.path.join(base_dir, "STREAMER_SPAM")
            app_path = os.path.join(spam_dir, "app.py")
            if not os.path.isfile(app_path):
                _write_log(self.log_path, f"[SPAM] app.py not found at {app_path}")
                return False
            try:
                log_file = open(os.path.join(spam_dir, "streamer_spam.log"), "a", encoding="utf-8")
                env = os.environ.copy()
                env["PORT"] = str(port)
                self._spam_api_proc = subprocess.Popen(
                    [sys.executable, app_path],
                    cwd=spam_dir,
                    env=env,
                    stdout=log_file,
                    stderr=log_file,
                )
            except Exception as exc:
                _write_log(self.log_path, f"[SPAM] Failed to launch app.py: {exc}")
                return False

            deadline = time.monotonic() + timeout_sec
            while time.monotonic() < deadline:
                if _is_port_open():
                    _write_log(self.log_path, f"[SPAM] STREAMER_SPAM running on 127.0.0.1:{port}")
                    return True
                if self._spam_api_proc.poll() is not None:
                    break
                time.sleep(0.3)
            return False

    def _streamer_spam_msg(self) -> str:
        port = 8090
        if not self._ensure_streamer_spam_running(port=port):
            return "❌ Could not start `STREAMER_SPAM/app.py` on port `8090`. Check `STREAMER_SPAM/streamer_spam.log`."
        return (
            f"✅ **STREAMER_SPAM is Running!**\n"
            f"• Dashboard URL: http://127.0.0.1:{port}"
        )

    def _ensure_like_api_running(self, port: int = 5900, timeout_sec: float = 10.0) -> bool:
        def _is_port_open() -> bool:
            try:
                with socket.create_connection(("127.0.0.1", port), timeout=0.5):
                    return True
            except OSError:
                return False

        if _is_port_open():
            return True

        with self._like_api_lock:
            if _is_port_open():
                return True
            base_dir = os.path.dirname(os.path.abspath(__file__))
            like_dir = os.path.join(base_dir, "LIKE-API-OB55-FIXED")
            app_path = os.path.join(like_dir, "app.py")
            if not os.path.isfile(app_path):
                _write_log(self.log_path, f"[LIKE] app.py not found at {app_path}")
                return False
            try:
                log_file = open(os.path.join(like_dir, "like_api.log"), "a", encoding="utf-8")
                env = os.environ.copy()
                env["PORT"] = str(port)
                self._like_api_proc = subprocess.Popen(
                    [sys.executable, app_path],
                    cwd=like_dir,
                    env=env,
                    stdout=log_file,
                    stderr=log_file,
                )
            except Exception as exc:
                _write_log(self.log_path, f"[LIKE] Failed to launch app.py: {exc}")
                return False

            deadline = time.monotonic() + timeout_sec
            while time.monotonic() < deadline:
                if _is_port_open():
                    _write_log(self.log_path, f"[LIKE] LIKE-API-OB55-FIXED running on 127.0.0.1:{port}")
                    return True
                if self._like_api_proc.poll() is not None:
                    break
                time.sleep(0.3)
            return False

    def _send_like_msg(self, target_uid: str, server_name: str = "BD") -> str:
        uid = (target_uid or "").strip()
        if not uid or not uid.isdigit():
            return "⚠️ Please enter a valid numeric Player UID (e.g. `1234567890`)."
        server = (server_name or "BD").strip().upper() or "BD"
        synced_count = _sync_accounts_to_like_txt()
        if synced_count <= 0:
            return "❌ No accounts found in `accounts.json` or `LIKE-API-OB55-FIXED/account_bd.txt`."
        if not self._ensure_like_api_running():
            return "❌ Could not start `LIKE-API-OB55-FIXED` on port `5900`. Check `LIKE-API-OB55-FIXED/like_api.log`."

        q = urllib.parse.urlencode({"uid": uid, "server_name": server, "key": "shappno_codexx"})
        url = f"http://127.0.0.1:5900/like?{q}"
        try:
            req = urllib.request.Request(url, method="GET")
            with urllib.request.urlopen(req, timeout=90) as resp:
                raw = resp.read().decode("utf-8", errors="replace")
            data = json.loads(raw)
        except urllib.error.HTTPError as exc:
            body = exc.read().decode("utf-8", errors="replace")
            try:
                err_json = json.loads(body)
                return f"❌ Like API Error ({exc.code}): `{err_json.get('error', body)}`"
            except Exception:
                return f"❌ Like API HTTP {exc.code}: `{body[:300]}`"
        except Exception as exc:
            return f"❌ Like API request failed: `{exc}`"

        if isinstance(data, dict) and data.get("error"):
            return f"❌ Like API Error: `{data['error']}`"

        nick = str(data.get("PlayerNickname", "-"))
        uid_res = data.get("UID", uid)
        before = data.get("LikesbeforeCommand", 0)
        after = data.get("LikesafterCommand", 0)
        given = int(data.get("LikesGivenByAPI", 0) or 0)
        badge = "✅" if given > 0 else "⚠️"
        return (
            f"{badge} **Like Request Completed (`{server}`)**\n"
            f"• Player: `{nick}` (`{uid_res}`)\n"
            f"• Likes: `{before}` → `{after}` (**+{given}**)\n"
            f"• Accounts Loaded: `{synced_count}`"
        )

    def _send_visit_msg(
        self,
        target_uid: str,
        multiplier: int = 100,
        progress_cb: Optional[Callable[[int, int, int], None]] = None,
    ) -> str:
        uid = (target_uid or "").strip()
        if not uid or not uid.isdigit():
            return "⚠️ Please enter a valid numeric Player UID (e.g. `1234567890`)."
        mult = max(1, min(int(multiplier or 100), 500))
        _sync_accounts_to_like_txt()

        base_dir = os.path.dirname(os.path.abspath(__file__))
        if base_dir not in sys.path:
            sys.path.insert(0, base_dir)
        try:
            import visit as _visit  # type: ignore
        except Exception as exc:
            return f"❌ Failed to load `visit.py`: `{exc}`"

        accounts: List[Tuple[str, str]] = []
        seen = set()
        for path in (
            os.path.join(base_dir, "LIKE-API-OB55-FIXED", "account_bd.txt"),
            os.path.join(base_dir, "HTG.txt"),
        ):
            if not os.path.isfile(path):
                continue
            try:
                with open(path, "r", encoding="utf-8") as fh:
                    for ln in fh:
                        s = ln.strip()
                        if not s or s.startswith("#") or ":" not in s:
                            continue
                        u, p = s.split(":", 1)
                        u, p = u.strip(), p.strip()
                        if u.isdigit() and p and u not in seen:
                            seen.add(u)
                            accounts.append((u, p))
            except Exception:
                pass

        if not accounts:
            return "❌ No accounts found in `accounts.json`, `account_bd.txt`, or `HTG.txt`."

        from concurrent.futures import ThreadPoolExecutor
        toks: List[Tuple[str, str, str]] = []
        def _fetch_tok(pair: Tuple[str, str]) -> Optional[Tuple[str, str, str]]:
            try:
                res = _visit.get_jwt(pair[0], pair[1])
                if res:
                    return (pair[0], res[0], res[1])
            except Exception:
                pass
            return None

        with ThreadPoolExecutor(max_workers=20) as pool:
            for item in pool.map(_fetch_tok, accounts):
                if item is not None:
                    toks.append(item)

        if not toks:
            return f"❌ Token generation failed for all `{len(accounts)}` accounts in `visit.py`."

        total_visits = len(toks) * mult
        player_name = ""
        try:
            like_dir = os.path.join(base_dir, "LIKE-API-OB55-FIXED")
            if like_dir not in sys.path:
                sys.path.insert(0, like_dir)
            import app as _like_app  # type: ignore
            from google.protobuf.json_format import MessageToJson  # type: ignore
            for _, tok_try, _ in toks[:3]:
                info_pb = _like_app.get_player_info(_like_app.enc(uid), "BD", tok_try)
                if info_pb is not None:
                    info_json = json.loads(MessageToJson(info_pb))
                    player_name = str((info_json.get("AccountInfo") or {}).get("PlayerNickname") or "").strip()
                    if player_name:
                        break
                time.sleep(0.4)
        except Exception:
            pass

        def _wrapped_prog(done: int, total: int, ok: int) -> None:
            if progress_cb is not None:
                progress_cb(done, total, ok, player_name)

        try:
            ok_count, total_visits = asyncio.run(
                _visit.send(toks, uid, multiplier=mult, progress_cb=_wrapped_prog if progress_cb is not None else None)
            )
        except Exception as exc:
            return f"❌ Visit failed: `{exc}`"

        badge = "✅" if ok_count > 0 else "⚠️"
        player_line = f"• Player: `{player_name}` (`{uid}`)\n" if player_name else f"• Target UID: `{uid}`\n"
        return (
            f"{badge} **Visit Request Completed**\n"
            f"{player_line}"
            f"• Accounts Ready: `{len(toks)}/{len(accounts)}`\n"
            f"• Successful Visits: `{ok_count}/{total_visits}` (`{len(toks)} × {mult}`)"
        )

    def _create_guest_accounts_msg(
        self,
        count: int = 1,
        custom_nick: str = "",
        custom_bio: str = "[b][c][FF0000]IG: osthir.fapor",
        progress_cb: Optional[Callable[[int, str], None]] = None,
    ) -> str:
        raw_cnt = int(count)
        infinite_mode = (raw_cnt == 0)
        n = 0 if infinite_mode else max(1, min(raw_cnt, 20))
        bio_text = (custom_bio or "[b][c][FF0000]IG: osthir.fapor").strip() or "[b][c][FF0000]IG: osthir.fapor"
        if infinite_mode:
            if self._guest_loop_running:
                return "⚠️ Infinite Guest Creation is already running! Click **⏹️ Stop Create** to stop it."
            self._guest_loop_stop.clear()
            self._guest_loop_running = True
        try:
            script_dir = os.path.dirname(os.path.abspath(__file__))
            if script_dir not in sys.path:
                sys.path.insert(0, script_dir)
            import FTC_account_generator as _gen  # type: ignore
        except Exception as exc:
            return f"❌ Failed to load `FTC_account_generator.py`: `{exc}`"

        created: List[Dict[str, Any]] = []
        failure: Optional[str] = None
        accounts_file = os.path.join(os.path.dirname(os.path.abspath(__file__)), "accounts.json")
        existing: List[Dict[str, Any]] = []
        if os.path.isfile(accounts_file):
            try:
                loaded = json.loads(open(accounts_file, "r", encoding="utf-8").read())
                if isinstance(loaded, list):
                    existing = loaded
            except Exception:
                existing = []

        try:
            serial_num = self._next_voira_num(existing)
            i = 0
            while infinite_mode or i < n:
                if infinite_mode and self._guest_loop_stop.is_set():
                    break
                i += 1
                if i > 0:
                    time.sleep(2.0)  # Pace registrations to reduce upstream rate limiting.
                uid, pw = _gen.register_garena_guest()
                oauth = _gen.guest_oauth_grant(uid, pw)
                access_token = oauth["access_token"]
                open_id = oauth["open_id"]

                use_custom = n == 1 and bool(custom_nick.strip())
                nick_arg = custom_nick.strip() if use_custom else self._format_voira_serial(serial_num)
                account_id = 0
                last_suggested = ""
                for attempt in range(25):
                    try:
                        account_id = _gen.major_register(nick_arg, access_token, open_id)
                        break
                    except RuntimeError as reg_err:
                        err_s = str(reg_err)
                        if "did not return account_id: {9:" in err_s:
                            if "{9: b'" in err_s:
                                last_suggested = err_s.split("{9: b'", 1)[1].split("'", 1)[0]
                            elif '{9: b"' in err_s:
                                last_suggested = err_s.split('{9: b"', 1)[1].split('"', 1)[0]
                            if not use_custom:
                                serial_num += 1
                                nick_arg = self._format_voira_serial(serial_num)
                                continue
                            if last_suggested:
                                nick_arg = last_suggested
                                use_custom = False
                                continue
                        raise
                if not account_id and last_suggested:
                    nick_arg = last_suggested
                    account_id = _gen.major_register(nick_arg, access_token, open_id)
                if not account_id:
                    raise RuntimeError(f"/MajorRegister failed to find available nickname near {nick_arg}")

                _gen.choose_newbie_choice(account_id, choice=1)
                login_info: Dict[str, Any] = {"account_id": account_id, "region": _gen.COUNTRY_CODE, "server_url": ""}
                try:
                    login_info = _gen.major_login(access_token, open_id)
                except Exception:
                    pass

                acc: Dict[str, Any] = {
                    "uid": uid,
                    "password": pw,
                    "open_id": open_id,
                    "access_token": access_token,
                    "account_id": account_id or login_info["account_id"],
                    "nickname": nick_arg,
                    "region": login_info.get("region") or _gen.COUNTRY_CODE,
                    "server_url": login_info.get("server_url") or "",
                    "created_at_utc": datetime.now(tz=timezone.utc).strftime("%Y-%m-%d %H:%M:%S UTC"),
                }
                bio_ok, bio_info = self._update_guest_bio(str(acc["uid"]), str(acc["password"]), bio=bio_text)
                acc["bio"] = bio_text
                acc["bio_updated"] = bio_ok
                created.append(acc)
                existing.append(acc)
                serial_num += 1
                with open(accounts_file, "w", encoding="utf-8") as fh:
                    json.dump(existing, fh, indent=2, ensure_ascii=False)
                _sync_accounts_to_like_txt()
                _write_log(
                    self.log_path,
                    f"[DC] Created Guest Account ({i}/{n if not infinite_mode else '∞'}): UID={acc['uid']} ID={acc['account_id']} "
                    f"Nick={acc['nickname']} Bio={bio_text!r} ({bio_info})",
                )
                if progress_cb is not None:
                    try:
                        progress_cb(len(created), str(acc["nickname"]))
                    except Exception:
                        pass
        except Exception as exc:
            import traceback as _tb
            _write_log(self.log_path, f"[DC] Create Guest Error:\n{_tb.format_exc()}")
            failure = str(exc)
            if not created:
                if infinite_mode:
                    self._guest_loop_running = False
                return f"❌ Failed to create Guest Account (1/{n if not infinite_mode else '∞'}): `{failure}`"
        finally:
            if infinite_mode:
                self._guest_loop_running = False
        last = created[-1]
        self._save_guest_credentials(
            str(last["uid"]),
            str(last["password"]),
            nickname=str(last.get("nickname", "")),
        )
        if infinite_mode:
            return f"⏹️ **Stopped Infinite Guest Creation!**\n• Total Created: `{len(created)}`\n• Latest: `{last['nickname']}` (`{last['uid']}`)"
        lines = [f"✅ **Created {len(created)} of {n} requested Guest Account(s)!**" if failure else f"✅ **Created {len(created)} new Guest Account(s)!**"]
        for idx, acc in enumerate(created, 1):
            prefix = f"**#{idx}** " if len(created) > 1 else ""
            lines.append(f"{prefix}`{acc['nickname']}`")
        return "\n".join(lines)

    def _resolve_guest_nickname(self, uid: str) -> str:
        u = (uid or "").strip()
        if not u:
            return ""
        accounts_file = os.path.join(os.path.dirname(os.path.abspath(__file__)), "accounts.json")
        if os.path.isfile(accounts_file):
            try:
                loaded = json.loads(open(accounts_file, "r", encoding="utf-8").read())
                if isinstance(loaded, list):
                    for acc in reversed(loaded):
                        if isinstance(acc, dict) and str(acc.get("uid", "")).strip() == u:
                            return str(acc.get("nickname", "")).strip()
            except Exception:
                pass
        return ""

    def _auto_load_from_created_accounts(self, save: bool = True) -> bool:
        saved = _load_saved_guest_accounts()
        if not saved:
            return False
        picked = saved[-1]
        u = str(picked.get("uid", "")).strip()
        p = str(picked.get("password", "")).strip()
        n = str(picked.get("nickname", "")).strip()
        if not u or not p:
            return False
        self.ff_uid = u
        self.ff_pass = p
        self.ff_nickname = n
        self._awaiting_uid = False
        if save:
            self._save_discord_config()
        return True

    def _save_guest_credentials(self, uid: str, pw: str, nickname: str = "") -> None:
        old_uid = self.ff_uid
        self.ff_uid = uid.strip()
        self.ff_pass = pw.strip()
        self.ff_nickname = nickname.strip() or self._resolve_guest_nickname(self.ff_uid)
        self._awaiting_uid = False
        self._save_discord_config()
        if old_uid and old_uid != self.ff_uid and self.cache_file and os.path.isfile(self.cache_file):
            try:
                os.remove(self.cache_file)
            except Exception:
                pass

    def start_ff_bot(self, fresh_login: bool = False) -> str:
        with self._lock:
            if self._worker is not None and self._worker.is_alive():
                return "already_running"
            if not self.ff_uid or not self.ff_pass:
                self._auto_load_from_created_accounts(save=True)
            if not self.ff_uid or not self.ff_pass:
                self._awaiting_uid = True
                return "missing_uid"
            self._stop_event = threading.Event()
            while not self._cmd_queue.empty():
                try:
                    self._cmd_queue.get_nowait()
                except queue.Empty:
                    break
            self._state.update({"phase": "starting", "team_code": "", "last_error": "", "members": []})
            stop_ev = self._stop_event
            uid, pw = self.ff_uid, self.ff_pass
            mode_key = self.mode_key
            auto_start = self.auto_start
            damage_escape = self.damage_escape

        def _worker_fn() -> None:
            lobby_sock: Optional[socket.socket] = None
            chat_sock: Optional[socket.socket] = None
            squad_info: Optional[Dict[str, Any]] = None
            events: List[Dict[str, Any]] = []
            sess: Optional[AuthSession] = None
            try:
                _write_log(self.log_path, f"[DC] Starting FF bot UID={uid} mode={mode_key} ...")
                sess = login_account(uid, pw, cache_path=self.cache_file, fresh_login=fresh_login)
                if stop_ev.is_set():
                    return
                lobby_sock, lobby_reader, chat_sock, chat_reader = connect_lobby_and_chat(
                    sess, connect_chat=not self.no_chat
                )
                if stop_ev.is_set():
                    return
                sq_m, sq_s = (11, 43) if mode_key == "cs" else (1, 1)
                squad_info, _ = create_squad_and_get_team_code(
                    lobby_sock, lobby_reader, sess, squad_mode=self.squad_mode, mode_byte=sq_m, sub_mode=sq_s
                )
                if not squad_info and (sq_m, sq_s) != (1, 1):
                    squad_info, _ = create_squad_and_get_team_code(
                        lobby_sock, lobby_reader, sess, squad_mode=self.squad_mode, mode_byte=1, sub_mode=1
                    )
                if not squad_info:
                    raise RuntimeError("No Team Code received from 0x0500")

                tcode = squad_info["team_code"]
                if self.code_path:
                    try:
                        open(self.code_path, "w", encoding="utf-8").write(f"{tcode}\n")
                    except Exception:
                        pass
                self._update_state({"phase": "lobby", "team_code": tcode})
                self.send_admin(
                    f"✅ **Bot is ONLINE!**\n"
                    f"• Team Code: `{tcode}`\n"
                    f"• Mode: `{mode_key.upper()}` | Auto-Start: `{'ON' if auto_start else 'OFF'}`\n"
                    f"Join from Free Fire using this Team Code!",
                    with_components=True,
                )
                events, lobby_sock, chat_sock = run_squad_and_match_loop(
                    lobby_sock,
                    lobby_reader,
                    chat_sock,
                    chat_reader,
                    sess,
                    squad_info,
                    out_path=self.out_path,
                    log_path=self.log_path,
                    code_path=self.code_path,
                    squad_mode=self.squad_mode,
                    auto_start=auto_start,
                    min_players=self.min_players,
                    start_delay=self.start_delay,
                    mode_key=mode_key,
                    move_hz=self.move_hz,
                    stop_event=stop_ev,
                    cmd_queue=self._cmd_queue,
                    damage_escape=damage_escape,
                    state_cb=self._update_state,
                    notify_cb=lambda m: self.send_admin(m),
                )
            except Exception as exc:
                self._update_state({"last_error": str(exc)})
                self.send_admin(f"❌ **Bot Error:** `{exc}`", with_components=True)
            finally:
                if sess is not None and lobby_sock is not None and squad_info:
                    try:
                        lobby_sock.sendall(
                            build_leave_squad_frame(sess.account_id, sess.session_blob_f22, sess.session_blob_f23)
                        )
                    except Exception:
                        pass
                for s in (lobby_sock, chat_sock):
                    if s is not None:
                        try:
                            s.close()
                        except Exception:
                            pass
                if sess is not None:
                    _save_session_json(self.out_path, sess, squad_info, events)
                self._update_state({"phase": "idle", "team_code": ""})
                self.send_admin("⏹ Lobby/Match ended — bot returned to `IDLE`.", with_components=True)

        self._worker = threading.Thread(target=_worker_fn, daemon=True)
        self._worker.start()
        return "started"

    def stop_ff_bot(self) -> bool:
        with self._lock:
            ev = self._stop_event
            running = self._worker is not None and self._worker.is_alive()
        if ev is not None and running:
            ev.set()
            return True
        return False

    def _save_discord_config(self) -> None:
        if not self.discord_config_path:
            return
        try:
            cfg = {
                "discord_bot_token": self.discord_token,
                "discord_admin_id": self.admin_id,
                "discord_channel_id": self.channel_id,
                "ff_uid": self.ff_uid,
                "ff_password": self.ff_pass,
                "ff_nickname": self.ff_nickname,
                "bot_level": int(self._state.get("bot_level", 0) or 0),
                "matches_played": int(self._state.get("matches_played", 0) or 0),
                "mode": self.mode_key,
                "auto_start": self.auto_start,
                "damage_escape": self.damage_escape,
            }
            with open(self.discord_config_path, "w", encoding="utf-8") as fh:
                json.dump(cfg, fh, indent=2)
            try:
                os.chmod(self.discord_config_path, 0o600)
            except Exception:
                pass
        except Exception:
            pass

    def _handle_command(self, action: str, arg_text: str = "") -> str:
        if action in ("start", "menu", "help"):
            return self.format_status()
        if action == "status":
            return self.format_status()
        if action in ("start_bot", "startbot"):
            res = self.start_ff_bot()
            if res == "started":
                return "🚀 Starting bot... Team Code will arrive shortly."
            if res == "missing_uid":
                return (
                    "⚠️ No Guest Account saved yet!\n"
                    "Send `UID:PASSWORD` (e.g. `1234567890:MyPass`) or click **🆕 Create Guest**."
                )
            return "ℹ️ Bot is already running."
        if action in ("stop_bot", "stopbot"):
            ok = self.stop_ff_bot()
            return "⏹ Stopping bot..." if ok else "ℹ️ Bot is already stopped."
        if action in ("start_match", "startmatch"):
            self._cmd_queue.put(("start_match", None))
            return "⚔️ Match start command sent."
        if action in ("cancel_match", "cancelmatch"):
            self._cmd_queue.put(("cancel_match", None))
            return "❌ Match cancel command sent."
        if action in ("new_team", "newteam"):
            self._cmd_queue.put(("new_team", None))
            return "🔁 Generating new Team Code..."
        if action == "cycle_mode":
            order = ["br", "cs", "classic"]
            nxt = order[(order.index(self.mode_key) + 1) % len(order)]
            self.mode_key = nxt
            self._cmd_queue.put(("set_mode", nxt))
            self._save_discord_config()
            return f"🎮 Mode changed to `{nxt.upper()}`."
        if action == "mode":
            m = arg_text.strip().lower()
            if m in MATCH_MODE_PRESETS:
                self.mode_key = m
                self._cmd_queue.put(("set_mode", m))
                self._save_discord_config()
                return f"🎮 Mode set to `{m.upper()}`."
            return "Usage: `!mode br` or `!mode cs` or `!mode classic`"
        if action == "toggle_auto":
            self.auto_start = not self.auto_start
            self._cmd_queue.put(("set_auto_start", self.auto_start))
            self._save_discord_config()
            return f"⚡ Auto-Start is now `{'ON' if self.auto_start else 'OFF'}`."
        if action == "toggle_dmg":
            self.damage_escape = not self.damage_escape
            self._cmd_queue.put(("set_damage_escape", self.damage_escape))
            self._save_discord_config()
            return f"🛡️ Damage->SafeZone is now `{'ON' if self.damage_escape else 'OFF'}`."
        if action == "set_uid_prompt":
            self._awaiting_uid = True
            return (
                "🔑 **Save Guest Account**\n"
                "Send your Guest ID and password in this format:\n"
                "`UID:PASSWORD` (e.g. `1234567890:MyPass`)"
            )
        if action == "setuid":
            raw = arg_text.strip()
            if raw and (":" in raw or " " in raw):
                parts = raw.split(":", 1) if ":" in raw else raw.split(None, 1)
                if len(parts) == 2 and parts[0].strip() and parts[1].strip():
                    self._save_guest_credentials(parts[0], parts[1])
                    return (
                        f"✅ Guest Account saved: `{self.ff_uid}`\n"
                        f"Click ▶️ **Start Bot** to go online with this account!"
                    )
            self._awaiting_uid = True
            return "Usage: `!setuid UID:PASSWORD` or send `UID:PASSWORD` directly."
        if action in ("create_guest", "createguest"):
            parts = arg_text.strip().split(None, 1) if arg_text.strip() else []
            cnt = 1
            nick = ""
            if parts:
                if parts[0].isdigit():
                    cnt = int(parts[0])
                    nick = parts[1].strip() if len(parts) > 1 else ""
                else:
                    nick = arg_text.strip()
            return self._create_guest_accounts_msg(count=cnt, custom_nick=nick)
        if action == "logs":
            if os.path.exists(self.log_path):
                try:
                    lines = open(self.log_path, "r", encoding="utf-8", errors="replace").read().splitlines()[-15:]
                    if lines:
                        return "📜 **Last 15 Log Lines:**\n```\n" + "\n".join(lines)[-1800:] + "\n```"
                except Exception:
                    pass
            return "No logs found yet."
        return self.format_status()

    def _register_slash_commands(self, app_id: str) -> None:
        cmds = [
            {"name": "menu", "description": "Free Fire Bot control panel"},
            {"name": "status", "description": "Show current Free Fire bot status"},
            {"name": "startbot", "description": "Start Free Fire bot & get Team Code"},
            {"name": "stopbot", "description": "Stop Free Fire bot"},
            {"name": "startmatch", "description": "Start squad match now"},
            {"name": "cancelmatch", "description": "Cancel matchmaking"},
            {"name": "newteam", "description": "Generate new Team Code"},
            {
                "name": "mode",
                "description": "Set game mode",
                "options": [
                    {
                        "name": "mode",
                        "description": "Game mode",
                        "type": 3,
                        "required": True,
                        "choices": [
                            {"name": "BR (Bermuda)", "value": "br"},
                            {"name": "CS (Clash Squad)", "value": "cs"},
                            {"name": "Classic", "value": "classic"},
                        ],
                    }
                ],
            },
            {
                "name": "setuid",
                "description": "Save Free Fire Guest UID:PASSWORD",
                "options": [
                    {
                        "name": "credentials",
                        "description": "Format: UID:PASSWORD",
                        "type": 3,
                        "required": True,
                    }
                ],
            },
            {"name": "logs", "description": "Show last 15 bot logs"},
            {
                "name": "createguest",
                "description": "Create new Free Fire Guest Account(s) with serial name & bio",
                "options": [
                    {
                        "name": "nickname",
                        "description": "Optional nickname (blank = VOIRA_DIBO⁰⁰⁰⁰¹ serial)",
                        "type": 3,
                        "required": False,
                    },
                    {
                        "name": "bio",
                        "description": "Optional bio (default: [b][c][FF0000]IG: osthir.fapor)",
                        "type": 3,
                        "required": False,
                    },
                    {
                        "name": "count",
                        "description": "How many accounts to create (1-20)",
                        "type": 4,
                        "required": False,
                    },
                ],
            },
            {
                "name": "like",
                "description": "Send Free Fire likes to a player UID via LIKE-API-OB55-FIXED",
                "options": [
                    {
                        "name": "uid",
                        "description": "Target Player UID",
                        "type": 3,
                        "required": True,
                    },
                    {
                        "name": "server",
                        "description": "Server region (default: BD)",
                        "type": 3,
                        "required": False,
                        "choices": [
                            {"name": "BD", "value": "BD"},
                            {"name": "IND", "value": "IND"},
                            {"name": "BR", "value": "BR"},
                            {"name": "US", "value": "US"},
                            {"name": "SAC", "value": "SAC"},
                            {"name": "NA", "value": "NA"},
                            {"name": "RU", "value": "RU"},
                            {"name": "ME", "value": "ME"},
                            {"name": "ID", "value": "ID"},
                        ],
                    },
                ],
            },
            {
                "name": "visit",
                "description": "Send Free Fire profile visits to a player UID via visit.py",
                "options": [
                    {
                        "name": "uid",
                        "description": "Target Player UID",
                        "type": 3,
                        "required": True,
                    },
                    {
                        "name": "multiplier",
                        "description": "Visits per account (default: 100)",
                        "type": 4,
                        "required": False,
                    },
                ],
            },
        ]
        self._discord_call("PUT", f"/applications/{app_id}/commands", cmds, timeout=15.0)

    def _respond_interaction(
        self,
        interaction_id: str,
        interaction_token: str,
        resp_type: int,
        data: Optional[Dict[str, Any]] = None,
    ) -> Optional[Any]:
        body: Dict[str, Any] = {"type": resp_type}
        if data is not None:
            body["data"] = data
        return self._discord_call(
            "POST",
            f"/interactions/{interaction_id}/{interaction_token}/callback",
            body,
            timeout=10.0,
        )

    def _handle_interaction(self, d: Dict[str, Any]) -> None:
        iid = str(d.get("id", ""))
        itoken = str(d.get("token", ""))
        itype = int(d.get("type", 0))
        member = d.get("member") or {}
        user = member.get("user") or d.get("user") or {}
        uid_str = str(user.get("id", ""))

        if uid_str != self.admin_id:
            self._respond_interaction(
                iid,
                itoken,
                4,
                {"content": "⛔ Unauthorized (Admin only).", "flags": 64},
            )
            return

        if itype == 3:  # Message Component (Button)
            custom_id = str((d.get("data") or {}).get("custom_id", "")).strip()
            ch_id = str(d.get("channel_id") or "")
            if custom_id == "streamer_spam":
                self._respond_interaction(iid, itoken, 5)  # DEFERRED_CHANNEL_MESSAGE_WITH_SOURCE
                def _bg_spam() -> None:
                    msg = self._streamer_spam_msg()
                    patched = self._discord_call(
                        "PATCH",
                        f"/webhooks/{self._app_id}/{itoken}/messages/@original",
                        {"content": "", "embeds": [self._make_embed_for_text(msg, title="🚀 Streamer Spam")], "components": self._components()},
                        timeout=15.0,
                    )
                    if patched is None:
                        self.send_admin(msg, with_components=True, channel_id=ch_id or None)
                threading.Thread(target=_bg_spam, daemon=True).start()
                return
            if custom_id == "send_visit":
                self._respond_interaction(
                    iid,
                    itoken,
                    9,  # Modal
                    {
                        "custom_id": "send_visit_modal",
                        "title": "Send Free Fire Profile Visits",
                        "components": [
                            {
                                "type": 1,
                                "components": [
                                    {
                                        "type": 4,
                                        "custom_id": "visit_uid_input",
                                        "label": "Target Player UID",
                                        "style": 1,
                                        "min_length": 4,
                                        "max_length": 20,
                                        "placeholder": "e.g. 1234567890",
                                        "required": True,
                                    }
                                ],
                            },
                            {
                                "type": 1,
                                "components": [
                                    {
                                        "type": 4,
                                        "custom_id": "visit_mult_input",
                                        "label": "Visits per account (1 - 500)",
                                        "style": 1,
                                        "min_length": 1,
                                        "max_length": 3,
                                        "value": "100",
                                        "placeholder": "100",
                                        "required": False,
                                    }
                                ],
                            },
                        ],
                    },
                )
                return
            if custom_id == "send_like":
                self._respond_interaction(
                    iid,
                    itoken,
                    9,  # Modal
                    {
                        "custom_id": "send_like_modal",
                        "title": "Send Free Fire Likes",
                        "components": [
                            {
                                "type": 1,
                                "components": [
                                    {
                                        "type": 4,
                                        "custom_id": "target_uid_input",
                                        "label": "Target Player UID",
                                        "style": 1,
                                        "min_length": 4,
                                        "max_length": 20,
                                        "placeholder": "e.g. 1234567890",
                                        "required": True,
                                    }
                                ],
                            },
                            {
                                "type": 1,
                                "components": [
                                    {
                                        "type": 4,
                                        "custom_id": "server_input",
                                        "label": "Server (BD, IND, BR, US, SAC, NA, RU, ME, ID)",
                                        "style": 1,
                                        "min_length": 2,
                                        "max_length": 4,
                                        "value": "BD",
                                        "placeholder": "BD",
                                        "required": False,
                                    }
                                ],
                            },
                        ],
                    },
                )
                return
            if custom_id == "stop_create_guest":
                if self._guest_loop_running:
                    self._guest_loop_stop.set()
                    msg = "⏹️ Stopping infinite guest account creation..."
                else:
                    msg = "ℹ️ Infinite guest creation is not running."
                self._respond_interaction(
                    iid,
                    itoken,
                    4,
                    {"embeds": [self._make_embed_for_text(msg, title="🆕 Guest Account Creator")], "components": self._components()},
                )
                return
            if custom_id == "create_guest":
                self._respond_interaction(
                    iid,
                    itoken,
                    9,  # Modal
                    {
                        "custom_id": "create_guest_modal",
                        "title": "Create Free Fire Guest Accounts",
                        "components": [
                            {
                                "type": 1,
                                "components": [
                                    {
                                        "type": 4,
                                        "custom_id": "amount_input",
                                        "label": "How many accounts? (0 = infinite, 1 - 20)",
                                        "style": 1,
                                        "min_length": 1,
                                        "max_length": 2,
                                        "value": "1",
                                        "placeholder": "1",
                                        "required": True,
                                    }
                                ],
                            },
                            {
                                "type": 1,
                                "components": [
                                    {
                                        "type": 4,
                                        "custom_id": "bio_input",
                                        "label": "Bio (optional)",
                                        "style": 1,
                                        "min_length": 1,
                                        "max_length": 64,
                                        "value": "[b][c][FF0000]IG: osthir.fapor",
                                        "placeholder": "[b][c][FF0000]IG: osthir.fapor",
                                        "required": False,
                                    }
                                ],
                            },
                        ],
                    },
                )
                return
            if custom_id == "set_uid_prompt":
                self._respond_interaction(
                    iid,
                    itoken,
                    9,  # Modal
                    {
                        "custom_id": "set_uid_modal",
                        "title": "Save Free Fire Guest Account",
                        "components": [
                            {
                                "type": 1,
                                "components": [
                                    {
                                        "type": 4,
                                        "custom_id": "uid_input",
                                        "label": "Guest UID",
                                        "style": 1,
                                        "min_length": 4,
                                        "max_length": 32,
                                        "placeholder": "1234567890",
                                        "required": True,
                                    }
                                ],
                            },
                            {
                                "type": 1,
                                "components": [
                                    {
                                        "type": 4,
                                        "custom_id": "pass_input",
                                        "label": "Guest Password",
                                        "style": 1,
                                        "min_length": 2,
                                        "max_length": 128,
                                        "placeholder": "YourGuestPassword",
                                        "required": True,
                                    }
                                ],
                            },
                        ],
                    },
                )
                return

            reply = self._handle_command(custom_id)
            if custom_id in ("status", "cycle_mode", "toggle_auto", "toggle_dmg", "start_bot", "stop_bot"):
                banner = "" if custom_id == "status" else reply
                self._respond_interaction(
                    iid,
                    itoken,
                    7,  # UPDATE_MESSAGE
                    {"content": "", "embeds": [self._status_embed(banner)], "components": self._components()},
                )
            else:
                self._respond_interaction(
                    iid,
                    itoken,
                    4,  # CHANNEL_MESSAGE_WITH_SOURCE
                    {"embeds": [self._make_embed_for_text(reply)], "components": self._components()},
                )
            return

        if itype == 5:  # Modal Submit
            modal_data = d.get("data") or {}
            modal_id = str(modal_data.get("custom_id", ""))
            ch_id = str(d.get("channel_id") or "")
            rows = modal_data.get("components") or []
            vals: Dict[str, str] = {}
            for row in rows:
                for comp in row.get("components") or []:
                    vals[str(comp.get("custom_id", ""))] = str(comp.get("value", "")).strip()

            if modal_id == "send_visit_modal":
                self._respond_interaction(iid, itoken, 5)  # DEFERRED_CHANNEL_MESSAGE_WITH_SOURCE
                t_uid = vals.get("visit_uid_input", "").strip()
                try:
                    mult = int(vals.get("visit_mult_input", "100") or "100")
                except Exception:
                    mult = 100
                def _bg_modal_visit() -> None:
                    _prog_busy = threading.Lock()
                    def _on_prog(done: int, total: int, ok: int, p_name: str = "") -> None:
                        if not _prog_busy.acquire(blocking=False):
                            return
                        def _send_patch() -> None:
                            try:
                                pct = (done * 100 // total) if total else 0
                                filled = int(20 * done / total) if total else 0
                                bar = "█" * filled + "░" * (20 - filled)
                                p_line = f"• Player: `{p_name}` (`{t_uid}`)\n" if p_name else f"• Target UID: `{t_uid}`\n"
                                emb = self._build_embed(
                                    title="👁️ Sending Visits...",
                                    description=(
                                        f"{p_line}"
                                        f"`[{bar}]` **{pct}%** (`{done}/{total}`)\n"
                                        f"• OK: `{ok}`"
                                    ),
                                    color=0x5865F2,
                                )
                                self._discord_call(
                                    "PATCH",
                                    f"/webhooks/{self._app_id}/{itoken}/messages/@original",
                                    {"content": "", "embeds": [emb]},
                                    timeout=5.0,
                                )
                            finally:
                                _prog_busy.release()
                        threading.Thread(target=_send_patch, daemon=True).start()

                    msg = self._send_visit_msg(t_uid, multiplier=mult, progress_cb=_on_prog)
                    patched = self._discord_call(
                        "PATCH",
                        f"/webhooks/{self._app_id}/{itoken}/messages/@original",
                        {"content": "", "embeds": [self._make_embed_for_text(msg, title="👁️ Free Fire Visit Bot")], "components": self._components()},
                        timeout=15.0,
                    )
                    if patched is None:
                        self.send_admin(msg, with_components=True, channel_id=ch_id or None)
                threading.Thread(target=_bg_modal_visit, daemon=True).start()
                return

            if modal_id == "send_like_modal":
                self._respond_interaction(iid, itoken, 5)  # DEFERRED_CHANNEL_MESSAGE_WITH_SOURCE
                t_uid = vals.get("target_uid_input", "").strip()
                srv = (vals.get("server_input", "").strip() or "BD").upper()
                def _bg_modal_like() -> None:
                    msg = self._send_like_msg(t_uid, srv)
                    patched = self._discord_call(
                        "PATCH",
                        f"/webhooks/{self._app_id}/{itoken}/messages/@original",
                        {"content": "", "embeds": [self._make_embed_for_text(msg, title="❤️ Free Fire Like API")], "components": self._components()},
                        timeout=15.0,
                    )
                    if patched is None:
                        self.send_admin(msg, with_components=True, channel_id=ch_id or None)
                threading.Thread(target=_bg_modal_like, daemon=True).start()
                return

            if modal_id == "create_guest_modal":
                self._respond_interaction(iid, itoken, 5)  # DEFERRED_CHANNEL_MESSAGE_WITH_SOURCE
                try:
                    cnt = int(vals.get("amount_input", "1") or "1")
                except Exception:
                    cnt = 1
                bio = vals.get("bio_input", "").strip() or "[b][c][FF0000]IG: osthir.fapor"
                def _bg_modal_create() -> None:
                    _g_busy = threading.Lock()
                    def _on_guest_prog(cnt_done: int, nick_done: str) -> None:
                        if not _g_busy.acquire(blocking=False):
                            return
                        def _patch_guest() -> None:
                            try:
                                title_txt = "♾️ Creating Guest Accounts (Live)..." if cnt == 0 else f"🆕 Creating Guest Accounts ({cnt_done}/{cnt})..."
                                emb = self._build_embed(
                                    title=title_txt,
                                    description=f"• Created: `{cnt_done}`\n• Latest: `{nick_done}`\n\nClick **⏹️ Stop Create** to stop.",
                                    color=0x57F287,
                                )
                                self._discord_call(
                                    "PATCH",
                                    f"/webhooks/{self._app_id}/{itoken}/messages/@original",
                                    {"content": "", "embeds": [emb], "components": self._components()},
                                    timeout=5.0,
                                )
                            finally:
                                _g_busy.release()
                        threading.Thread(target=_patch_guest, daemon=True).start()

                    msg = self._create_guest_accounts_msg(count=cnt, custom_bio=bio, progress_cb=_on_guest_prog)
                    patched = self._discord_call(
                        "PATCH",
                        f"/webhooks/{self._app_id}/{itoken}/messages/@original",
                        {"content": "", "embeds": [self._make_embed_for_text(msg, title="🆕 Guest Account Creator")], "components": self._components()},
                        timeout=15.0,
                    )
                    if patched is None:
                        self.send_admin(msg, with_components=True, channel_id=ch_id or None)
                threading.Thread(target=_bg_modal_create, daemon=True).start()
                return

            g_uid = vals.get("uid_input", "")
            g_pw = vals.get("pass_input", "")
            if g_uid and g_pw:
                self._save_guest_credentials(g_uid, g_pw)
                msg = (
                    f"✅ Guest Account saved: `{self.ff_uid}`\n"
                    f"Click ▶️ **Start Bot** to go online with this account!"
                )
            else:
                msg = "⚠️ Please enter a valid UID and Password."
            self._respond_interaction(
                iid,
                itoken,
                4,
                {"embeds": [self._make_embed_for_text(msg, title="🔑 Guest Credentials")], "components": self._components()},
            )
            return

        if itype == 2:  # Slash Command
            data = d.get("data") or {}
            cmd = str(data.get("name", "")).lower()
            ch_id = str(d.get("channel_id") or "")
            opts = {str(o.get("name", "")): o.get("value", "") for o in (data.get("options") or [])}
            if cmd == "visit":
                self._respond_interaction(iid, itoken, 5)  # DEFERRED_CHANNEL_MESSAGE_WITH_SOURCE
                t_uid = str(opts.get("uid", "")).strip()
                try:
                    mult = int(opts.get("multiplier") or 100)
                except Exception:
                    mult = 100
                def _bg_slash_visit() -> None:
                    _prog_busy = threading.Lock()
                    def _on_prog(done: int, total: int, ok: int, p_name: str = "") -> None:
                        if not _prog_busy.acquire(blocking=False):
                            return
                        def _send_patch() -> None:
                            try:
                                pct = (done * 100 // total) if total else 0
                                filled = int(20 * done / total) if total else 0
                                bar = "█" * filled + "░" * (20 - filled)
                                p_line = f"• Player: `{p_name}` (`{t_uid}`)\n" if p_name else f"• Target UID: `{t_uid}`\n"
                                emb = self._build_embed(
                                    title="👁️ Sending Visits...",
                                    description=(
                                        f"{p_line}"
                                        f"`[{bar}]` **{pct}%** (`{done}/{total}`)\n"
                                        f"• OK: `{ok}`"
                                    ),
                                    color=0x5865F2,
                                )
                                self._discord_call(
                                    "PATCH",
                                    f"/webhooks/{self._app_id}/{itoken}/messages/@original",
                                    {"content": "", "embeds": [emb]},
                                    timeout=5.0,
                                )
                            finally:
                                _prog_busy.release()
                        threading.Thread(target=_send_patch, daemon=True).start()

                    msg = self._send_visit_msg(t_uid, multiplier=mult, progress_cb=_on_prog)
                    patched = self._discord_call(
                        "PATCH",
                        f"/webhooks/{self._app_id}/{itoken}/messages/@original",
                        {"content": "", "embeds": [self._make_embed_for_text(msg, title="👁️ Free Fire Visit Bot")], "components": self._components()},
                        timeout=15.0,
                    )
                    if patched is None:
                        self.send_admin(msg, with_components=True, channel_id=ch_id or None)
                threading.Thread(target=_bg_slash_visit, daemon=True).start()
                return
            if cmd == "like":
                self._respond_interaction(iid, itoken, 5)  # DEFERRED_CHANNEL_MESSAGE_WITH_SOURCE
                t_uid = str(opts.get("uid", "")).strip()
                srv = (str(opts.get("server", "")).strip() or "BD").upper()
                def _bg_slash_like() -> None:
                    msg = self._send_like_msg(t_uid, srv)
                    patched = self._discord_call(
                        "PATCH",
                        f"/webhooks/{self._app_id}/{itoken}/messages/@original",
                        {"content": "", "embeds": [self._make_embed_for_text(msg, title="❤️ Free Fire Like API")], "components": self._components()},
                        timeout=15.0,
                    )
                    if patched is None:
                        self.send_admin(msg, with_components=True, channel_id=ch_id or None)
                threading.Thread(target=_bg_slash_like, daemon=True).start()
                return
            if cmd == "createguest":
                self._respond_interaction(iid, itoken, 5)  # DEFERRED_CHANNEL_MESSAGE_WITH_SOURCE
                nick = str(opts.get("nickname", "")).strip()
                bio = str(opts.get("bio", "")).strip() or "[b][c][FF0000]IG: osthir.fapor"
                try:
                    cnt = int(opts.get("count") or 1)
                except Exception:
                    cnt = 1
                def _bg_slash_create() -> None:
                    msg = self._create_guest_accounts_msg(count=cnt, custom_nick=nick, custom_bio=bio)
                    patched = self._discord_call(
                        "PATCH",
                        f"/webhooks/{self._app_id}/{itoken}/messages/@original",
                        {"content": "", "embeds": [self._make_embed_for_text(msg, title="🆕 Guest Account Creator")], "components": self._components()},
                        timeout=15.0,
                    )
                    if patched is None:
                        self.send_admin(msg, with_components=True, channel_id=ch_id or None)
                threading.Thread(target=_bg_slash_create, daemon=True).start()
                return
            arg_txt = str(opts.get("mode") or opts.get("credentials") or "")
            reply = self._handle_command(cmd, arg_txt)
            emb = self._status_embed() if cmd in ("menu", "status", "start", "help") else self._make_embed_for_text(reply)
            self._respond_interaction(
                iid,
                itoken,
                4,
                {"embeds": [emb], "components": self._components()},
            )

    def _handle_message(self, d: Dict[str, Any]) -> None:
        author = d.get("author") or {}
        if author.get("bot"):
            return
        uid_str = str(author.get("id", ""))
        ch_id = str(d.get("channel_id", ""))
        txt = str(d.get("content") or "").strip()
        if not txt:
            return

        if uid_str != self.admin_id:
            if txt.startswith(("!", "/")):
                self.send_admin("⛔ Unauthorized (Admin only).", channel_id=ch_id)
            return

        if txt.startswith(("!", "/")):
            parts = txt[1:].split(None, 1)
            cmd = parts[0].split("@")[0].lower()
            arg_txt = parts[1] if len(parts) > 1 else ""
            if cmd == "visit":
                v_parts = arg_txt.split()
                t_uid = v_parts[0] if v_parts else ""
                try:
                    mult = int(v_parts[1]) if len(v_parts) > 1 else 100
                except Exception:
                    mult = 100
                def _bg_msg_visit() -> None:
                    reply = self._send_visit_msg(t_uid, multiplier=mult)
                    self.send_admin(reply, with_components=True, channel_id=ch_id)
                threading.Thread(target=_bg_msg_visit, daemon=True).start()
                return
            if cmd == "like":
                like_parts = arg_txt.split()
                t_uid = like_parts[0] if like_parts else ""
                srv = like_parts[1].upper() if len(like_parts) > 1 else "BD"
                def _bg_msg_like() -> None:
                    reply = self._send_like_msg(t_uid, srv)
                    self.send_admin(reply, with_components=True, channel_id=ch_id)
                threading.Thread(target=_bg_msg_like, daemon=True).start()
                return
            reply = self._handle_command(cmd, arg_txt)
            self.send_admin(reply, with_components=True, channel_id=ch_id)
        elif self._awaiting_uid or (":" in txt and txt.split(":", 1)[0].strip().isdigit()):
            reply = self._handle_command("setuid", txt)
            self.send_admin(reply, with_components=True, channel_id=ch_id)

    def run_forever(self) -> int:
        gw_info = self._discord_call("GET", "/gateway/bot", timeout=10.0)
        if not isinstance(gw_info, dict) or not gw_info.get("url"):
            print("[!] Invalid Discord Bot Token or network error!")
            return 1

        gw_base = str(gw_info["url"]).rstrip("/")
        gw_url = f"{gw_base}/?v=10&encoding=json"
        intents = (1 << 0) | (1 << 9) | (1 << 12) | (1 << 15)  # GUILDS | GUILD_MESSAGES | DIRECT_MESSAGES | MESSAGE_CONTENT
        greeted = False
        backoff = 2.0

        try:
            while True:
                ws: Optional[_SimpleWSClient] = None
                hb_stop = threading.Event()
                seq_box = {"s": None}
                try:
                    ws = _SimpleWSClient(gw_url, timeout=15.0)
                    hello = ws.recv_message(timeout=15.0)
                    if not hello:
                        raise ConnectionError("No Discord Gateway Hello")
                    hello_pkt = json.loads(hello[1].decode("utf-8"))
                    hb_interval = float((hello_pkt.get("d") or {}).get("heartbeat_interval", 41250)) / 1000.0

                    def _hb_loop() -> None:
                        time.sleep(min(hb_interval * random.uniform(0.1, 0.5), 5.0))
                        while not hb_stop.is_set():
                            try:
                                if ws is not None:
                                    ws.send_text(json.dumps({"op": 1, "d": seq_box["s"]}))
                            except Exception:
                                break
                            hb_stop.wait(hb_interval)

                    hb_thread = threading.Thread(target=_hb_loop, daemon=True)
                    hb_thread.start()

                    identify = {
                        "op": 2,
                        "d": {
                            "token": self.discord_token,
                            "intents": intents,
                            "properties": {
                                "os": sys.platform,
                                "browser": "ff_ob56_bot",
                                "device": "ff_ob56_bot",
                            },
                            "presence": {
                                "activities": [{"name": "Free Fire • /menu", "type": 0}],
                                "status": "online",
                                "afk": False,
                            },
                        },
                    }
                    ws.send_text(json.dumps(identify))
                    backoff = 2.0

                    while True:
                        msg = ws.recv_message(timeout=max(hb_interval + 15.0, 60.0))
                        if msg is None:
                            continue
                        opcode, payload = msg
                        if opcode == 0x8:
                            close_code = struct.unpack("!H", payload[:2])[0] if len(payload) >= 2 else 0
                            close_reason = payload[2:].decode("utf-8", "replace") if len(payload) > 2 else ""
                            if close_code == 4014 and (intents & (1 << 15)):
                                intents &= ~(1 << 15)
                                _write_log(
                                    self.log_path,
                                    "[DC] MESSAGE_CONTENT intent (4014) disabled in Developer Portal; "
                                    "falling back to Buttons/Slash Commands/DM mode.",
                                )
                            raise ConnectionError(
                                f"Discord Gateway closed connection (code={close_code} {close_reason})".strip()
                            )
                        if opcode != 0x1:
                            continue
                        pkt = json.loads(payload.decode("utf-8", "replace"))
                        if pkt.get("s") is not None:
                            seq_box["s"] = pkt["s"]
                        op = pkt.get("op")
                        if op == 1:
                            ws.send_text(json.dumps({"op": 1, "d": seq_box["s"]}))
                        elif op in (7, 9):
                            raise ConnectionError(f"Discord Gateway requested reconnect (op={op})")
                        elif op == 0:
                            ev_t = pkt.get("t")
                            ev_d = pkt.get("d") or {}
                            if ev_t == "READY":
                                user_obj = ev_d.get("user") or {}
                                bot_user = user_obj.get("username", "DiscordBot")
                                app_id = str((ev_d.get("application") or {}).get("id") or user_obj.get("id") or "")
                                self._app_id = app_id
                                _write_log(
                                    self.log_path,
                                    f"[DC] Discord Bot @{bot_user} started! Admin ID={self.admin_id}",
                                )
                                self._save_discord_config()
                                if app_id:
                                    threading.Thread(
                                        target=self._register_slash_commands, args=(app_id,), daemon=True
                                    ).start()
                                if not greeted:
                                    greeted = True
                                    self.send_admin(
                                        "",
                                        with_components=True,
                                        embed=self._status_embed(
                                            f"🤖 **@{bot_user}** is ONLINE! Click **🆕 Create Guest** to generate a new account."
                                        ),
                                    )
                            elif ev_t == "INTERACTION_CREATE":
                                threading.Thread(
                                    target=self._handle_interaction, args=(ev_d,), daemon=True
                                ).start()
                            elif ev_t == "MESSAGE_CREATE":
                                threading.Thread(
                                    target=self._handle_message, args=(ev_d,), daemon=True
                                ).start()
                except KeyboardInterrupt:
                    raise
                except Exception as exc:
                    _write_log(self.log_path, f"[DC] Gateway reconnect in {backoff:.1f}s ({exc})")
                    time.sleep(backoff)
                    backoff = min(backoff * 1.5, 20.0)
                finally:
                    hb_stop.set()
                    if ws is not None:
                        ws.close()
        except KeyboardInterrupt:
            self.stop_ff_bot()
            _write_log(self.log_path, "[DC] Discord bot stopped by Ctrl+C.")
        return 0


def _load_dotenv_files() -> None:
    """Load KEY=VALUE pairs from local .env files without extra dependencies (Pella/VPS friendly)."""
    candidates = [".env", os.path.join(os.path.dirname(os.path.abspath(__file__)), ".env")]
    seen = set()
    for env_path in candidates:
        ap = os.path.abspath(env_path)
        if ap in seen or not os.path.isfile(ap):
            continue
        seen.add(ap)
        try:
            with open(ap, "r", encoding="utf-8") as ef:
                for raw_line in ef:
                    line = raw_line.strip()
                    if not line or line.startswith("#") or "=" not in line:
                        continue
                    if line.startswith("export "):
                        line = line[7:].strip()
                    k, v = line.split("=", 1)
                    k = k.strip()
                    v = v.strip()
                    if len(v) >= 2 and ((v[0] == v[-1] == '"') or (v[0] == v[-1] == "'")):
                        v = v[1:-1]
                    if k and k not in os.environ:
                        os.environ[k] = v
        except Exception:
            pass


def _load_discord_config(path: str) -> Dict[str, Any]:
    if path and os.path.isfile(path):
        try:
            data = json.loads(open(path, "r", encoding="utf-8").read())
            if isinstance(data, dict):
                return data
        except Exception:
            pass
    return {}


def _sync_accounts_to_like_txt() -> int:
    """Sync all UID:password entries from accounts.json into LIKE-API-OB55-FIXED/account_bd.txt."""
    base_dir = os.path.dirname(os.path.abspath(__file__))
    like_txt = os.path.join(base_dir, "LIKE-API-OB55-FIXED", "account_bd.txt")
    merged: Dict[str, str] = {}

    if os.path.isfile(like_txt):
        try:
            with open(like_txt, "r", encoding="utf-8") as fh:
                for line in fh:
                    s = line.strip()
                    if not s or s.startswith("#") or ":" not in s:
                        continue
                    u, p = s.split(":", 1)
                    u = u.strip()
                    p = p.strip().rstrip(",").strip()
                    if u.isdigit() and p:
                        merged[u] = p
        except Exception:
            pass

    for fname in ("accounts.json", "created_accounts.json"):
        fpath = os.path.join(base_dir, fname)
        if not os.path.isfile(fpath):
            continue
        try:
            raw = json.loads(open(fpath, "r", encoding="utf-8").read())
            if isinstance(raw, list):
                for item in raw:
                    if not isinstance(item, dict):
                        continue
                    u = str(item.get("uid", "")).strip()
                    p = str(item.get("password", "")).strip()
                    if u.isdigit() and p:
                        merged[u] = p
        except Exception:
            pass

    if merged:
        os.makedirs(os.path.dirname(like_txt), exist_ok=True)
        content = "\n".join(f"{u}:{p}" for u, p in merged.items()) + "\n"
        with open(like_txt, "w", encoding="utf-8") as fh:
            fh.write(content)
        spam_txt = os.path.join(base_dir, "STREAMER_SPAM", "accounts.txt")
        if os.path.isdir(os.path.dirname(spam_txt)):
            with open(spam_txt, "w", encoding="utf-8") as fh:
                fh.write(content)
    return len(merged)


def _load_saved_guest_accounts() -> List[Dict[str, str]]:
    for fname in ("accounts.json", "created_accounts.json"):
        if os.path.exists(fname):
            try:
                raw = json.loads(open(fname, "r", encoding="utf-8").read())
                if isinstance(raw, list):
                    return [
                        x for x in raw
                        if isinstance(x, dict) and str(x.get("uid", "")).strip() and str(x.get("password", "")).strip()
                    ]
            except Exception:
                pass
    return []


def _prompt_bot_credentials(cli_uid: str, cli_password: str) -> Tuple[str, str]:
    uid = (cli_uid or "").strip()
    pw = (cli_password or "").strip()
    saved = _load_saved_guest_accounts()

    if not uid:
        if saved:
            print("\nSaved guest accounts (created_accounts.json):")
            for idx, acc in enumerate(saved[:15], 1):
                nick = acc.get("nickname") or "-"
                print(f"  [{idx}] UID={acc['uid']} | Nick={nick}")
        raw_in = input("Bot Guest UID (or # from list, or UID:PASSWORD): ").strip()
        if not raw_in:
            return "", ""
        if saved and raw_in.isdigit() and 1 <= int(raw_in) <= min(len(saved), 15):
            picked = saved[int(raw_in) - 1]
            return str(picked["uid"]).strip(), (pw or str(picked["password"]).strip())
        if ":" in raw_in:
            parts = raw_in.split(":", 1)
            return parts[0].strip(), (pw or parts[1].strip())
        if " " in raw_in:
            parts = raw_in.split(None, 1)
            return parts[0].strip(), (pw or parts[1].strip())
        uid = raw_in

    if not pw:
        for acc in saved:
            if str(acc.get("uid", "")).strip() == uid:
                matched_pw = str(acc.get("password", "")).strip()
                raw_pw = input("Bot Guest Password (blank = use saved from created_accounts.json): ").strip()
                return uid, (raw_pw or matched_pw)
        pw = input("Bot Guest Password: ").strip()
    return uid, pw


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Free Fire OB56 — Bot Online + Instant Team Code + Auto Match Start + Live UDP Match + Discord Bot"
    )
    parser.add_argument("--discord", "--dc", action="store_true", help="Run as Admin-only Discord Control Bot")
    parser.add_argument("--cli", action="store_true", help="Force classic terminal CLI mode instead of Discord Bot")
    parser.add_argument("--discord-token", default="", help="Discord Bot Token (or env DISCORD_BOT_TOKEN)")
    parser.add_argument("--discord-admin", default="", help="Discord Admin User ID (or env DISCORD_ADMIN_ID)")
    parser.add_argument("--discord-channel", default="", help="Optional Discord Channel ID (or env DISCORD_CHANNEL_ID)")
    parser.add_argument("--discord-config", default="discord_config.json", help="Saved Discord config JSON file")
    parser.add_argument("--uid", default="", help="Bot Guest UID (prompts if omitted)")
    parser.add_argument("--password", default="", help="Bot Guest Password (prompts if omitted)")
    parser.add_argument("--squad-mode", type=int, default=3, choices=[2, 3], help="2=Duo, 3=Squad (default 3)")
    parser.add_argument("--mode", default="br", choices=["br", "classic", "cs"], help="Auto-start game mode (default br)")
    parser.add_argument("--min-players", type=int, default=2, help="Min squad size to trigger auto-start (default 2)")
    parser.add_argument("--start-delay", type=float, default=2.5, help="Delay (sec) after join before auto-start (default 2.5)")
    parser.add_argument("--move-hz", type=float, default=10.0, help="In-match cmd=2001 movement rate in Hz (default 10)")
    parser.add_argument("--no-damage-escape", action="store_true", help="Disable sprinting to Safe Zone on damage (S2C 2010)")
    parser.add_argument("--no-chat", action="store_true", help="Skip Chat TCP (:39801) and use Lobby TCP only")
    parser.add_argument("--fresh-login", action="store_true", help="Bypass team_login_cache.json and force fresh /MajorLogin")
    parser.add_argument("--cache-file", default="team_login_cache.json", help="Cached login session file (avoids Protection Bypass)")
    parser.add_argument("--no-auto-start", action="store_true", help="Only hold lobby & log squad without starting match")
    parser.add_argument("--once", action="store_true", help="Create squad, print Team Code, leave and exit immediately")
    parser.add_argument("--duration", type=float, default=0.0, help="Max lobby wait seconds (0 = until Ctrl+C)")
    parser.add_argument("--match-duration", type=float, default=0.0, help="Max UDP match seconds (0 = until match end / Ctrl+C)")
    parser.add_argument("--no-leave", action="store_true", help="Do not send 0x0519 sub=7 leave squad on exit")
    parser.add_argument("--out", default="team_code_session.json", help="Save session & events JSON")
    parser.add_argument("--log", default="team_bot.log", help="Append timestamped events + Team Code to log file")
    parser.add_argument("--code-file", default="team_code.txt", help="Write latest 7-digit Team Code to plain text file")
    args = parser.parse_args()

    _load_dotenv_files()
    dc_cfg = _load_discord_config(args.discord_config)
    dc_token = (
        args.discord_token
        or os.environ.get("DISCORD_BOT_TOKEN")
        or DEFAULT_DISCORD_BOT_TOKEN
        or str(dc_cfg.get("discord_bot_token", ""))
    ).strip()
    dc_admin = (
        args.discord_admin
        or os.environ.get("DISCORD_ADMIN_ID")
        or DEFAULT_DISCORD_ADMIN_ID
        or str(dc_cfg.get("discord_admin_id", ""))
    ).strip()
    dc_channel = (
        args.discord_channel
        or os.environ.get("DISCORD_CHANNEL_ID")
        or DEFAULT_DISCORD_CHANNEL_ID
        or str(dc_cfg.get("discord_channel_id", ""))
    ).strip()

    use_discord = args.discord or (not args.cli and not args.once and not args.uid)
    if use_discord:
        if not dc_token and sys.stdin and sys.stdin.isatty():
            try:
                dc_token = input("Enter Discord Bot Token: ").strip()
            except EOFError:
                dc_token = ""
        if not dc_admin and sys.stdin and sys.stdin.isatty():
            try:
                dc_admin = input("Enter Discord Admin User ID: ").strip()
            except EOFError:
                dc_admin = ""
        if not dc_token or not dc_admin:
            print(
                "[!] Discord Bot Token or Admin ID is missing!\n"
                "    Set DEFAULT_DISCORD_BOT_TOKEN and DEFAULT_DISCORD_ADMIN_ID in bot.py\n"
                "    (or use env DISCORD_BOT_TOKEN / DISCORD_ADMIN_ID or --discord-token)."
            )
            return 1
        ff_uid = (args.uid or str(dc_cfg.get("ff_uid", "")) or DEFAULT_GUEST_UID).strip()
        ff_pass = (args.password or str(dc_cfg.get("ff_password", "")) or DEFAULT_GUEST_PASS).strip()
        ff_nick = str(dc_cfg.get("ff_nickname", "")).strip()
        if not ff_uid or not ff_pass:
            saved_accs = _load_saved_guest_accounts()
            if saved_accs:
                latest = saved_accs[-1]
                ff_uid = str(latest.get("uid", "")).strip()
                ff_pass = str(latest.get("password", "")).strip()
                ff_nick = ff_nick or str(latest.get("nickname", "")).strip()
        ctrl = DiscordBotController(
            discord_token=dc_token,
            admin_id=dc_admin,
            ff_uid=ff_uid,
            ff_pass=ff_pass,
            ff_nickname=ff_nick,
            bot_level=int(dc_cfg.get("bot_level", 0) or 0),
            matches_played=int(dc_cfg.get("matches_played", 0) or 0),
            channel_id=dc_channel,
            mode_key=str(dc_cfg.get("mode") or args.mode),
            squad_mode=args.squad_mode,
            min_players=args.min_players,
            start_delay=args.start_delay,
            move_hz=args.move_hz,
            auto_start=bool(dc_cfg["auto_start"]) if "auto_start" in dc_cfg else (not args.no_auto_start),
            damage_escape=bool(dc_cfg["damage_escape"]) if "damage_escape" in dc_cfg else (not args.no_damage_escape),
            cache_file=args.cache_file,
            log_path=args.log,
            out_path=args.out,
            code_path=args.code_file,
            discord_config_path=args.discord_config,
            no_chat=args.no_chat,
        )
        return ctrl.run_forever()

    uid, password = _prompt_bot_credentials(args.uid, args.password)
    if not uid or not password:
        print("[!] UID and Password are required.")
        return 1

    _write_log(args.log, f"[1/4] Logging in Guest UID {uid} via Garena OAuth + /MajorLogin ...")
    sess = login_account(uid, password, cache_path=args.cache_file, fresh_login=args.fresh_login)
    _write_log(args.log, f"      -> account_id={sess.account_id}, region={sess.region}, lobby={sess.lobby_tcp}")

    _write_log(args.log, f"[2/4] Connecting Lobby TCP ({sess.lobby_tcp}) & Chat TCP ({sess.chat_tcp}) ...")
    lobby_sock, lobby_reader, chat_sock, chat_reader = connect_lobby_and_chat(
        sess, connect_chat=not args.no_chat
    )
    _write_log(args.log, "      -> OB55 Online handshake complete!")

    events: List[Dict[str, Any]] = []
    squad_info: Optional[Dict[str, Any]] = None
    try:
        _write_log(args.log, "[3/4] Creating Squad (0x0519 sub=1) to generate Team Code ...")
        sq_m, sq_s = (11, 43) if args.mode == "cs" else (1, 1)
        squad_info, seen_frames = create_squad_and_get_team_code(
            lobby_sock, lobby_reader, sess, squad_mode=args.squad_mode, mode_byte=sq_m, sub_mode=sq_s
        )
        if not squad_info and (sq_m, sq_s) != (1, 1):
            squad_info, seen_frames = create_squad_and_get_team_code(
                lobby_sock, lobby_reader, sess, squad_mode=args.squad_mode, mode_byte=1, sub_mode=1
            )
        if not squad_info:
            types_seen = [hex(fr.get("frame_type", 0)) for fr in seen_frames]
            _write_log(args.log, f"[!] No Team Code in 0x0500 within timeout. Frames seen: {types_seen}")
            return 2

        team_code = squad_info["team_code"]
        _write_log(args.log, f"TEAM CODE: {team_code} (room={squad_info.get('group_room_id')})")
        if args.code_file:
            try:
                with open(args.code_file, "w", encoding="utf-8") as cf:
                    cf.write(f"{team_code}\n")
            except Exception:
                pass
        print("\n" + "=" * 54)
        print(f"  TEAM CODE : {team_code}")
        print(f"  BOT UID   : {sess.account_id} ({sess.region})")
        print(f"  AUTO-START: {'ON (' + args.mode.upper() + ')' if (not args.no_auto_start and not args.once) else 'OFF'}")
        print(f"  LOG FILE  : {args.log} | CODE FILE: {args.code_file}")
        print("=" * 54 + "\n", flush=True)
        _save_session_json(args.out, sess, squad_info, events)

        if not args.once:
            _write_log(args.log, "[4/4] Waiting for your join -> Auto Match Start -> Live UDP Play ...")
            events, lobby_sock, chat_sock = run_squad_and_match_loop(
                lobby_sock,
                lobby_reader,
                chat_sock,
                chat_reader,
                sess,
                squad_info,
                out_path=args.out,
                log_path=args.log,
                code_path=args.code_file,
                squad_mode=args.squad_mode,
                auto_start=not args.no_auto_start,
                min_players=args.min_players,
                start_delay=args.start_delay,
                mode_key=args.mode,
                duration_sec=args.duration,
                match_duration=args.match_duration,
                move_hz=args.move_hz,
                damage_escape=not args.no_damage_escape,
            )
    finally:
        if squad_info and not args.no_leave:
            try:
                lobby_sock.sendall(
                    build_leave_squad_frame(sess.account_id, sess.session_blob_f22, sess.session_blob_f23)
                )
            except Exception:
                pass
        for s in (lobby_sock, chat_sock):
            if s is not None:
                try:
                    s.close()
                except Exception:
                    pass
        _save_session_json(args.out, sess, squad_info, events)
        _write_log(log_path=args.log, msg=f"[DONE] Session saved to {args.out}")
    return 0


if __name__ == "__main__":
    sys.exit(main())

