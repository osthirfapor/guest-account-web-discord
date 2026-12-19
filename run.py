#!/usr/bin/env python3
"""Unified launcher for VOIRA Ops Web Dashboard + all backend services."""

import os
import subprocess
import sys
import time
import urllib.request
import webbrowser

ROOT_DIR = os.path.dirname(os.path.abspath(__file__))
NODE_EXE = r"C:\Program Files\nodejs\node.exe"


def _spawn(cmd, cwd, env=None, log_name=None):
    merged_env = os.environ.copy()
    if env:
        merged_env.update(env)
    stdout = subprocess.DEVNULL
    stderr = subprocess.STDOUT
    if log_name:
        log_f = open(os.path.join(cwd, log_name), "a", encoding="utf-8")
        stdout = log_f
        stderr = log_f
    return subprocess.Popen(cmd, cwd=cwd, env=merged_env, stdout=stdout, stderr=stderr)


def main():
    procs = []
    try:
        print("[1/5] Starting LIKE-API (5900)...")
        procs.append(_spawn(
            [sys.executable, "app.py"],
            os.path.join(ROOT_DIR, "LIKE-API-OB55-FIXED"),
            {"PORT": "5900"},
            "like_api.log",
        ))

        print("[2/5] Starting STREAMER_SPAM (8090)...")
        procs.append(_spawn(
            [sys.executable, "app.py"],
            os.path.join(ROOT_DIR, "STREAMER_SPAM"),
            {"PORT": "8090"},
            "streamer_spam.log",
        ))

        print("[3/5] Starting JXE_GLORY_OB56 Guild Bot (8080)...")
        procs.append(_spawn(
            [sys.executable, "app.py"],
            os.path.join(ROOT_DIR, "JXE_GLORY_OB56"),
            {"PORT": "8080"},
            "guild_bot.log",
        ))

        voira_dir = os.path.join(ROOT_DIR, "voira-ops-—-free-fire-bot-&-automation-suite")
        if os.path.isfile(NODE_EXE):
            print("[4/5] Starting VOIRA Ops Web (3000)...")
            procs.append(_spawn(
                [NODE_EXE, os.path.join("node_modules", "tsx", "dist", "cli.mjs"), "server.ts"],
                voira_dir,
                log_name="voira_ops.log",
            ))
        else:
            print("[WARN] Node.js not found, skipping VOIRA Ops (3000).")

        for _ in range(20):
            try:
                urllib.request.urlopen("http://127.0.0.1:3000/api/health", timeout=1)
                break
            except Exception:
                time.sleep(0.4)

        print("[5/5] Opening http://127.0.0.1:3000 & starting Discord Bot (bot.py)...")
        webbrowser.open("http://127.0.0.1:3000")
        bot_proc = subprocess.Popen([sys.executable, os.path.join(ROOT_DIR, "bot.py")], cwd=ROOT_DIR)
        procs.append(bot_proc)
        bot_proc.wait()
    except KeyboardInterrupt:
        print("\nStopping all services...")
    finally:
        for p in procs:
            try:
                if p.poll() is None:
                    p.terminate()
            except Exception:
                pass


if __name__ == "__main__":
    main()
