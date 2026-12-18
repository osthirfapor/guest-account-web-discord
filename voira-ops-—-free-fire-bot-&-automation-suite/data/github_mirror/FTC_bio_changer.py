"""UID + Password -> Profile Bio (Signature) Changer for Free Fire OB55.

Built from the captured POST /UpdateSocialBasicInfo endpoint (for educational use
on your own account).
"""

from __future__ import annotations

import argparse
import getpass
import sys

from auth_http import GameHttpClient


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Update your own Free Fire guest account bio via /UpdateSocialBasicInfo"
    )
    parser.add_argument("--uid", help="Guest account UID")
    parser.add_argument("--password", help="Guest account password")
    parser.add_argument("--bio", help="New bio / signature text")
    args = parser.parse_args()

    uid = (args.uid or input("Guest UID: ")).strip()
    password = (args.password or getpass.getpass("Guest Password: ")).strip()
    bio = args.bio if args.bio is not None else input("New Bio: ").strip()

    if not uid or not password:
        print("[!] UID and Password are required.")
        return 1
    if not bio:
        print("[!] Bio text cannot be empty.")
        return 1

    client = GameHttpClient()
    print(f"[1/2] Logging in Guest UID {uid} ...")
    sess = client.login(uid, password)
    print(f"      -> OK: account_id={sess.account_id}, region={sess.region}, server={sess.server_url}")

    print("[2/2] Sending encrypted /UpdateSocialBasicInfo ...")
    res = client.update_bio(bio)
    if res["ok"]:
        print(f"      -> SUCCESS! account_id={res['account_id']}")
        print(f"      -> Updated bio: {res['bio']}")
        return 0

    print(f"      -> Unexpected response (raw_hex={res['raw_hex']})")
    return 1


if __name__ == "__main__":
    sys.exit(main())
