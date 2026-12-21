"""Force Accessibility prefs via lockdown and capture the device's reaction.

Non-destructive, reversible: writes AssistiveTouchEnabledByiTunes (and/or
VoiceOverTouchEnabledByiTunes) in com.apple.Accessibility - the same mechanism
iTunes used. Watches syslog for AccessibilityUIServer / SpringBoard / VoiceOver.

    python lab/tools/ui_accessibility_probe.py --key assistivetouch
    python lab/tools/ui_accessibility_probe.py --key voiceover --seconds 15
    python lab/tools/ui_accessibility_probe.py --key assistivetouch --off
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
KEYS = {
    "assistivetouch": "AssistiveTouchEnabledByiTunes",
    "voiceover": "VoiceOverTouchEnabledByiTunes",
    "invert": "InvertDisplayEnabledByiTunes",
}
KEEP = re.compile(r"accessib|voiceover|assistive|AXRuntime|SpringBoard|Setup|backboard", re.I)


async def run(args) -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.syslog import SyslogService

    C.ensure_dirs()
    ts = time.strftime("%Y%m%d-%H%M%S")
    jsonl = C.LOGS / f"ui-a11y-{ts}.jsonl"
    out = C.SNAPSHOTS / f"ui-a11y-{ts}.json"

    ld = await create_using_usbmux(serial=UDID, pair_timeout=30)
    print(f"[*] {C.now_iso()} paired={ld.paired}")

    key = KEYS[args.key]
    value = 0 if args.off else 1
    report: dict = {"ts": C.now_iso(), "udid": UDID, "key": key, "value": value}

    t0 = time.monotonic()
    events: list[dict] = []
    stop = asyncio.Event()

    async def pump():
        try:
            svc = SyslogService(ld)
            async for line in svc.watch():
                if isinstance(line, bytes):
                    line = line.decode("utf-8", "replace")
                events.append({"t": round(time.monotonic() - t0, 2), "line": line})
        except Exception as e:  # noqa: BLE001
            events.append({"t": round(time.monotonic() - t0, 2),
                           "line": f"<syslog ended: {type(e).__name__}: {e}>"})

    task = asyncio.create_task(pump())
    await asyncio.sleep(1.5)

    before = None
    try:
        before = await ld.get_value(domain="com.apple.Accessibility", key=key)
        print(f"  before: {key} = {before!r}")
        report["before"] = repr(before)
    except Exception as e:  # noqa: BLE001
        print(f"  before read ERR: {type(e).__name__}: {e}")
        report["before"] = f"ERR {type(e).__name__}: {e}"[:160]

    try:
        resp = await asyncio.wait_for(ld.set_value(value, "com.apple.Accessibility", key), 8.0)
        report["set_resp"] = repr(resp)[:300]
        print(f"  SetValue -> {resp!r}")
    except Exception as e:  # noqa: BLE001
        report["set_resp"] = f"ERR {type(e).__name__}: {e}"[:300]
        print(f"  SetValue ERR {type(e).__name__}: {e}")

    await asyncio.sleep(2.0)
    try:
        after = await ld.get_value(domain="com.apple.Accessibility", key=key)
        print(f"  after:  {key} = {after!r}")
        report["after"] = repr(after)
    except Exception as e:  # noqa: BLE001
        report["after"] = f"ERR {type(e).__name__}: {e}"[:160]

    print(f"\n  >>> If it worked, the accessibility UI should appear on the phone now. "
          f"Leaving it set for {args.seconds:.0f}s while syslog records.\n", flush=True)
    try:
        await asyncio.wait_for(stop.wait(), args.seconds)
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

    hits = [e for e in events if KEEP.search(e["line"])]
    report["hits"] = [e["line"][:240] for e in hits[:120]]
    out.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")

    print(f"[*] {len(hits)} accessib/SpringBoard/Setup lines in {len(events)}:")
    for e in hits[:40]:
        print(f"   [{e['t']:6.1f}s] {e['line'][:220]}")
    print(f"\n[*] {jsonl}\n[*] {out}")

    try:
        await ld.close()
    except Exception:  # noqa: BLE001
        pass
    return 0


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="force Accessibility prefs via lockdown")
    ap.add_argument("--key", choices=sorted(KEYS), default="assistivetouch")
    ap.add_argument("--off", action="store_true")
    ap.add_argument("--seconds", type=float, default=12.0)
    args = ap.parse_args()
    return asyncio.run(run(args))


if __name__ == "__main__":
    raise SystemExit(main())
