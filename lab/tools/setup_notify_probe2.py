"""Post setup-finished Darwin notifications and capture the device reaction.

Candidates come from pymobiledevice3's notification catalogue and lockdownd's
own strings:
  * com.apple.purplebuddy.setupdone    (BYSetupAssistantFinishedDarwinNotification)
  * com.apple.purplebuddy.setupexited
  * com.apple.mobile.lockdown.activation_state  (control: known to be observed)

Non-destructive: only Darwin notifications are posted; no value or file is written.
The full syslog is saved under lab/logs (sensitive).

    python lab/tools/setup_notify_probe2.py
"""
from __future__ import annotations

import os

import asyncio
import json
import pathlib
import re
import sys
import time
import warnings

warnings.filterwarnings("ignore")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")

POSTS = [
    "com.apple.purplebuddy.setupdone",
    "com.apple.purplebuddy.setupexited",
    "com.apple.mobile.lockdown.activation_state",
]

WATCH = {"SpringBoard", "Setup", "wifid", "lockdownd", "backboardd", "purplebuddy", "mobileactivationd"}
KEYWORDS = re.compile(r"setup|activat|brick|home|dismiss|present|scene|unlock|lock", re.I)


def hms(line: str) -> str:
    m = re.search(r"(\d{2}:\d{2}:\d{2}\.\d{3})", line)
    return m.group(1) if m else "--:--:--.---"


def image_of(line: str) -> str:
    m = re.search(r"\s(?:localhost|iPhone)\s+([A-Za-z0-9_.+()-]{1,60})(?:\[\d+\])?", line)
    if m:
        return m.group(1)
    for token in WATCH:
        if token in line:
            return token
    return "-"


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.notification_proxy import NotificationProxyService
    from pymobiledevice3.services.syslog import SyslogService

    C.ensure_dirs()
    ts = time.strftime("%Y%m%d-%H%M%S")
    jsonl = C.LOGS / f"setup-notify-{ts}.jsonl"

    ld = await create_using_usbmux(serial=UDID, pair_timeout=30)
    print(f"[*] {C.now_iso()} paired={ld.paired}", flush=True)

    t0 = time.monotonic()
    events: list[dict] = []
    posts: list[dict] = []

    async def pump_syslog():
        try:
            svc = SyslogService(ld)
            async for line in svc.watch():
                if isinstance(line, bytes):
                    line = line.decode("utf-8", "replace")
                events.append({"t": round(time.monotonic() - t0, 3), "line": line})
        except Exception as e:  # noqa: BLE001
            events.append({"t": round(time.monotonic() - t0, 3),
                           "line": f"<syslog ended: {type(e).__name__}: {e}>"})

    sys_task = asyncio.create_task(pump_syslog())
    await asyncio.sleep(2.0)
    print("  capturing syslog; posting notifications ...", flush=True)

    nsvc = NotificationProxyService(ld)
    try:
        for name in POSTS:
            t = round(time.monotonic() - t0, 3)
            posts.append({"t": t, "name": name})
            try:
                await nsvc.notify_post(name)
                print(f"  POST {t:>7.3f}s  {name}", flush=True)
            except Exception as e:  # noqa: BLE001
                print(f"  POST ERR {name}: {type(e).__name__}: {e}", flush=True)
            await asyncio.sleep(5.0)
        await asyncio.sleep(4.0)
    finally:
        try:
            await nsvc.close()
        except Exception:  # noqa: BLE001
            pass

    sys_task.cancel()
    try:
        await sys_task
    except (asyncio.CancelledError, Exception):  # noqa: BLE001
        pass

    with jsonl.open("w", encoding="utf-8") as f:
        for ev in events:
            f.write(json.dumps(ev, ensure_ascii=False) + "\n")

    print(f"\n[*] {len(events)} syslog lines -> {jsonl}")
    for p in posts:
        lo, hi = p["t"], p["t"] + 5.0
        sub = [e for e in events if lo <= e["t"] < hi]
        hot = [e for e in sub
               if image_of(e["line"]) in WATCH and KEYWORDS.search(e["line"])]
        print(f"\n== post {p['name']} at t={p['t']}s: {len(sub)} lines, {len(hot)} hot")
        for e in hot[:25]:
            print(f"   +{e['t'] - p['t']:.2f}s {e['line'][:250]}")

    try:
        await ld.close()
    except Exception:  # noqa: BLE001
        pass
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
