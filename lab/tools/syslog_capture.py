"""Capture the device syslog to disk with process/keyword filters.

Examples:
    python lab/tools/syslog_capture.py --duration 30 --process afc,sandboxd,bookassetd
    python lab/tools/syslog_capture.py --duration 20 --grep "AFC" --console-all
    python lab/tools/syslog_capture.py --duration 20 --process mobileactivationd,trustd

All entries are written to lab/logs/syslog-*.jsonl. The console shows only
matches unless --console-all is given. Duration-bounded; safe to run anytime.
"""
from __future__ import annotations

import argparse
import asyncio
import json
import pathlib
import sys
from collections import Counter

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402


def _line(entry) -> str:
    ts = getattr(entry, "timestamp", None)
    hms = ts.strftime("%H:%M:%S.%f")[:-3] if ts else "--:--:--.---"
    image = getattr(entry, "image_name", "?") or "?"
    pid = getattr(entry, "pid", "?")
    msg = getattr(entry, "message", "") or ""
    return f"{hms} {image}[{pid}] {msg}"


def _matches(entry, processes: list[str], greps: list[str], excludes: list[str]) -> bool:
    image = (getattr(entry, "image_name", "") or "").lower()
    filename = (getattr(entry, "filename", "") or "").lower()
    msg = (getattr(entry, "message", "") or "").lower()
    if processes and not any(p in image or p in filename for p in processes):
        return False
    if greps and not any(g in msg for g in greps):
        return False
    if excludes and any(x in msg or x in image for x in excludes):
        return False
    return True


async def run(args) -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.os_trace import OsTraceService

    C.ensure_dirs()
    processes = [p.strip().lower() for p in (args.process or "").split(",") if p.strip()]
    greps = [g.lower() for g in (args.grep or "").split(",") if g.strip()]
    excludes = [x.lower() for x in (args.exclude or "bluetoothd").split(",") if x.strip()]

    path = C.log_file("syslog", "jsonl")
    handle = path.open("w", encoding="utf-8")
    counts: Counter[str] = Counter()
    shown = 0
    total = 0

    ld = await create_using_usbmux(serial=args.udid)
    svc = OsTraceService(ld)
    await svc.connect()
    trigger_task = None
    if args.trigger:
        trigger_task = asyncio.create_task(
            C.run_trigger(args.trigger, args.trigger_delay, label="trigger")
        )
    try:
        async def pump():
            nonlocal shown, total
            async for entry in svc.syslog():
                total += 1
                image = getattr(entry, "image_name", "?") or "?"
                counts[image] += 1
                rec = {
                    "ts": entry.timestamp.isoformat() if getattr(entry, "timestamp", None) else None,
                    "pid": getattr(entry, "pid", None),
                    "image": image,
                    "level": str(getattr(entry, "level", "")),
                    "subsystem": getattr(getattr(entry, "label", None), "subsystem", ""),
                    "category": getattr(getattr(entry, "label", None), "category", ""),
                    "message": getattr(entry, "message", ""),
                }
                handle.write(json.dumps(rec, ensure_ascii=False) + "\n")
                handle.flush()
                if args.console_all or _matches(entry, processes, greps, excludes):
                    print(_line(entry), flush=True)
                    shown += 1

        try:
            await asyncio.wait_for(pump(), timeout=args.duration)
        except asyncio.TimeoutError:
            pass
    finally:
        if trigger_task is not None and not trigger_task.done():
            trigger_task.cancel()
        try:
            await svc.close()
        except Exception:
            pass
        try:
            await ld.close()
        except Exception:
            pass
        handle.close()

    print(f"[*] captured {total} entries, printed {shown}; file: {path}")
    print("[*] top processes:")
    for image, n in counts.most_common(12):
        print(f"    {n:>6}  {image}")
    return 0


def main() -> int:
    C.setup_console()
    ap = argparse.ArgumentParser(description="Device syslog capture")
    ap.add_argument("--duration", type=float, default=20.0)
    ap.add_argument("--process", default="", help="comma list, matched on image/filename")
    ap.add_argument("--grep", default="", help="comma list, matched on message")
    ap.add_argument("--exclude", default="bluetoothd", help="comma list, matched on message/image")
    ap.add_argument("--console-all", action="store_true")
    ap.add_argument("--udid", default=None, help="pin the target UDID")
    ap.add_argument("--trigger", default="", help="shell command to run mid-capture")
    ap.add_argument("--trigger-delay", type=float, default=2.0)
    args = ap.parse_args()
    return asyncio.run(run(args))


if __name__ == "__main__":
    raise SystemExit(main())
