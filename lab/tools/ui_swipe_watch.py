"""Live syslog watcher for the lock-screen -> activation-screen transition.

Streams com.apple.syslog_relay while the operator performs a fixed action
timeline (swipe up, sleep/wake, swipe up again), stamps every line with host
receive time, then reports which processes/images logged in each window.

Read-only; nothing is sent to the device.

    python lab/tools/ui_swipe_watch.py
    python lab/tools/ui_swipe_watch.py --seconds 90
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

WATCH = [
    "SpringBoard", "BackBoard", "backboardd", "setup", "Setup",
    "activation", "Activation", "MobileActivation", "mobileactivation",
    "lockdownd", "runningboardd", "FrontBoard", "frontboard",
    "WebSheet", "WebKit", "SafariViewService", "Preferences", "Camera",
    "spotboard", "SBMainWorkspace", "SBDeviceLock", "LockScreen",
    "RemoteUI", "AXRuntime", "accessibility", "VoiceOver",
]

LINE_RE = re.compile(
    r"^(?:\S+\s+\d+\s+)?(?:\d{4}-\d{2}-\d{2}[ T])?\d{1,2}:\d{2}:\d{2}(?:\.\d+)?\S*\s+"
    r"(?:localhost|\S+)\s+([A-Za-z0-9_.+()\-]{1,60})(?:\[\d+\])?"
)


def image_of(line: str) -> str:
    m = LINE_RE.match(line)
    if m:
        return m.group(1)
    m = re.search(r"image=([A-Za-z0-9_.+\-]{1,60})", line)
    if m:
        return m.group(1)
    for token in WATCH:
        if token in line:
            return token
    return "-"


async def run(args) -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.syslog import SyslogService

    C.ensure_dirs()
    ts = time.strftime("%Y%m%d-%H%M%S")
    jsonl = C.LOGS / f"ui-swipe-watch-{ts}.jsonl"
    summary = C.SNAPSHOTS / f"ui-swipe-watch-{ts}.json"
    C.LOGS.mkdir(parents=True, exist_ok=True)

    ld = await create_using_usbmux(serial=UDID, pair_timeout=30)
    print(f"[*] {C.now_iso()} paired={ld.paired} udid={UDID}")

    t0 = time.monotonic()
    events: list[dict] = []
    stop = asyncio.Event()

    async def pump() -> None:
        svc = SyslogService(ld)
        try:
            async for line in svc.watch():
                if isinstance(line, bytes):
                    line = line.decode("utf-8", "replace")
                ev = {"t": round(time.monotonic() - t0, 2), "wall": C.now_iso(), "line": line}
                events.append(ev)
                if stop.is_set():
                    break
        except Exception as e:  # noqa: BLE001
            events.append({"t": round(time.monotonic() - t0, 2), "wall": C.now_iso(),
                           "line": f"<stream ended: {type(e).__name__}: {e}>"})
        finally:
            stop.set()

    task = asyncio.create_task(pump())

    # Action timeline relative to t0.
    script = [
        (2.0, "BASELINE — leave the phone untouched on the lock screen (flashlight visible)."),
        (10.0, "ACTION 1 — swipe up now; stop on the activation screen and hold it."),
        (24.0, "ACTION 2 — press the side button to sleep; wake it back to the lock screen."),
        (36.0, "ACTION 3 — swipe up again to the activation screen and keep it there."),
        (args.seconds - 12.0, "HOLD — leave it on the activation screen."),
    ]
    script = [(t, msg) for t, msg in script if 0 <= t < args.seconds]
    script.sort()

    print(f"[*] capturing for {args.seconds:.0f}s; follow the prompts:\n", flush=True)
    for at, msg in script:
        delay = at - (time.monotonic() - t0)
        if delay > 0:
            try:
                await asyncio.wait_for(stop.wait(), delay)
            except asyncio.TimeoutError:
                pass
        if stop.is_set():
            break
        print(f"[{at:5.1f}s] {msg}", flush=True)

    if not stop.is_set():
        try:
            await asyncio.wait_for(stop.wait(), max(5.0, args.seconds - (time.monotonic() - t0)))
        except asyncio.TimeoutError:
            pass
    stop.set()
    task.cancel()
    try:
        await task
    except (asyncio.CancelledError, Exception):  # noqa: BLE001
        pass

    with jsonl.open("w", encoding="utf-8") as f:
        for ev in events:
            f.write(json.dumps(ev, ensure_ascii=False) + "\n")

    # --- window analysis -------------------------------------------------
    windows = {
        "baseline_0_10s": (0.0, 10.0),
        "after_swipe1_10_24s": (10.0, 24.0),
        "sleepwake_24_36s": (24.0, 36.0),
        "after_swipe2_36s_end": (36.0, args.seconds + 1),
    }
    report: dict = {"ts": ts, "udid": UDID, "seconds": args.seconds, "events": len(events),
                    "stream_ok": any("stream ended" not in e["line"] for e in events) and len(events) > 0,
                    "windows": {}}

    for name, (lo, hi) in windows.items():
        subset = [e for e in events if lo <= e["t"] < hi]
        counts: dict[str, int] = {}
        for e in subset:
            img = image_of(e["line"])
            counts[img] = counts.get(img, 0) + 1
        top = sorted(counts.items(), key=lambda kv: -kv[1])[:15]
        hits = sorted({img for img, c in counts.items() if img in WATCH})
        report["windows"][name] = {"lines": len(subset), "top_images": top, "watch_hits": hits}
        print(f"\n== {name}  ({len(subset)} lines) ==")
        for img, c in top:
            print(f"   {c:6d}  {img}")
        if hits:
            print(f"   watch-hit images: {', '.join(hits)}")

    # Lines that specifically mention activation/setup in any window.
    act = [e for e in events if re.search(r"activat|Setup|BrickState|hactivat", e["line"], re.I)]
    report["activation_lines"] = [e["line"][:260] for e in act[:60]]
    if act:
        print(f"\n[*] {len(act)} activation-related lines; first 15:")
        for e in act[:15]:
            print(f"   [{e['t']:6.1f}s] {e['line'][:220]}")

    summary.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    print(f"\n[*] events: {jsonl}")
    print(f"[*] summary: {summary}")
    try:
        await ld.close()
    except Exception:  # noqa: BLE001
        pass
    return 0


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="Lock-screen -> activation-screen syslog watch")
    ap.add_argument("--seconds", type=float, default=70.0)
    args = ap.parse_args()
    return asyncio.run(run(args))


if __name__ == "__main__":
    raise SystemExit(main())
