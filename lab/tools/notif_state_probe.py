"""Probe the daemon's activation/brick Darwin notifications with syslog capture.

Observes com.apple.mobile.lockdown.activation_state / brick_state, posts them
back through the notification proxy, and streams syslog for the whole window so
the reacting processes are visible even if the screen change is transient.

Non-destructive: the post only broadcasts a Darwin name.

    python lab/tools/notif_state_probe.py --seconds 30
"""
from __future__ import annotations

import os

import argparse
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
NAMES = [
    "com.apple.mobile.lockdown.activation_state",
    "com.apple.mobile.lockdown.brick_state",
    "com.apple.mobile.activation.identity_changed",
]

WATCH = ("SpringBoard", "BackBoard", "backboardd", "setup", "Setup", "activation",
         "Activation", "MobileActivation", "mobileactivation", "lockdownd",
         "runningboardd", "FrontBoard", "WebSheet", "Preferences", "Camera",
         "SpringBoardServices", "SBDeviceLock")


def image_of(line: str) -> str:
    m = re.search(r"image=([A-Za-z0-9_.+\-]{1,60})", line)
    if m:
        return m.group(1)
    m = re.match(r"^(?:\S+\s+\d+\s+)?(?:\d{4}-\d{2}-\d{2}[ T])?\d{1,2}:\d{2}:\d{2}(?:\.\d+)?\S*\s+"
                 r"(?:localhost|\S+)\s+([A-Za-z0-9_.+()\-]{1,60})(?:\[\d+\])?", line)
    if m:
        return m.group(1)
    for token in WATCH:
        if token in line:
            return token
    return "-"


async def run(args) -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.notification_proxy import NotificationProxyService
    from pymobiledevice3.services.syslog import SyslogService

    C.ensure_dirs()
    ts = time.strftime("%Y%m%d-%H%M%S")
    jsonl = C.LOGS / f"notif-state-{ts}.jsonl"
    out = C.SNAPSHOTS / f"notif-state-{ts}.json"

    ld = await create_using_usbmux(serial=UDID, pair_timeout=30)
    print(f"[*] {C.now_iso()} paired={ld.paired}")

    t0 = time.monotonic()
    events: list[dict] = []
    relays: list[dict] = []
    results: dict[str, str] = {}
    stop = asyncio.Event()

    async def pump_syslog():
        try:
            svc = SyslogService(ld)
            async for line in svc.watch():
                if isinstance(line, bytes):
                    line = line.decode("utf-8", "replace")
                events.append({"t": round(time.monotonic() - t0, 2), "line": line})
        except Exception as e:  # noqa: BLE001
            events.append({"t": round(time.monotonic() - t0, 2),
                           "line": f"<syslog ended: {type(e).__name__}: {e}>"})

    sys_task = asyncio.create_task(pump_syslog())
    await asyncio.sleep(2.0)

    print("\n" + "=" * 62)
    print("  WATCH THE PHONE SCREEN NOW - next ~20s")
    print("=" * 62 + "\n", flush=True)

    nsvc = NotificationProxyService(ld)
    try:
        for name in NAMES:
            try:
                await nsvc.notify_register_dispatch(name)
                results[f"observe:{name}"] = "ok"
                print(f"  observe OK  {name}")
            except Exception as e:  # noqa: BLE001
                results[f"observe:{name}"] = f"ERR {type(e).__name__}: {e}"[:160]
                print(f"  observe ERR {name}: {type(e).__name__}: {e}")

        await asyncio.sleep(1.5)
        post_t = round(time.monotonic() - t0, 2)
        for name in NAMES:
            try:
                await nsvc.notify_post(name)
                results[f"post:{name}"] = "ok"
                print(f"  POST    OK  {name}")
            except Exception as e:  # noqa: BLE001
                results[f"post:{name}"] = f"ERR {type(e).__name__}: {e}"[:160]
                print(f"  POST    ERR {name}: {type(e).__name__}: {e}")

        async def collect():
            async for msg in nsvc.receive_notification():
                relays.append({"t": round(time.monotonic() - t0, 2), "msg": repr(msg)[:240]})
                print(f"  relay: {repr(msg)[:200]}")

        try:
            await asyncio.wait_for(collect(), max(4.0, args.seconds - (time.monotonic() - t0)))
        except asyncio.TimeoutError:
            pass
        except Exception as e:  # noqa: BLE001
            print(f"  relay stream: {type(e).__name__}: {e}")
    finally:
        try:
            await nsvc.close()
        except Exception:  # noqa: BLE001
            pass

    stop.set()
    sys_task.cancel()
    try:
        await sys_task
    except (asyncio.CancelledError, Exception):  # noqa: BLE001
        pass

    with jsonl.open("w", encoding="utf-8") as f:
        for ev in events:
            f.write(json.dumps(ev, ensure_ascii=False) + "\n")

    def window(lo, hi):
        sub = [e for e in events if lo <= e["t"] < hi]
        counts: dict[str, int] = {}
        for e in sub:
            img = image_of(e["line"])
            counts[img] = counts.get(img, 0) + 1
        return {
            "lines": len(sub),
            "top": sorted(counts.items(), key=lambda kv: -kv[1])[:12],
            "watch": sorted({i for i, _ in counts.items() if i in WATCH}),
        }

    report = {
        "ts": C.now_iso(), "udid": UDID, "post_t": post_t,
        "results": results, "relays": relays,
        "windows": {
            "before_post": window(0.0, post_t),
            "first_8s_after": window(post_t, post_t + 8.0),
            "after": window(post_t + 8.0, 1e9),
        },
        "activation_lines": [e["line"][:240] for e in events
                             if re.search(r"activat|BrickState|hactivat|setup", e["line"], re.I)][:80],
        "events_file": str(jsonl),
    }
    out.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")

    for label, w in report["windows"].items():
        print(f"\n== {label}: {w['lines']} lines, watch-images={w['watch']}")
        for img, c in w["top"][:8]:
            print(f"   {c:5d}  {img}")

    print(f"\n[*] post at t={post_t}s; relays={len(relays)}")
    print(f"[*] {jsonl}\n[*] {out}")

    try:
        await ld.close()
    except Exception:  # noqa: BLE001
        pass
    return 0


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="activation/brick Darwin notification probe + syslog")
    ap.add_argument("--seconds", type=float, default=25.0)
    args = ap.parse_args()
    return asyncio.run(run(args))


if __name__ == "__main__":
    raise SystemExit(main())
