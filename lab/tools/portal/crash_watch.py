"""Long-run crash-focused syslog watcher for AT7 (run 10 loop).

Streams com.apple.syslog_relay for up to --duration seconds (default 12h)
and writes ONLY crash-relevant lines to lab/logs/at7-crash-watch-<ts>.jsonl:
WebContent deaths, ReportCrash, jetsam, WebKit crash signatures,
EXC_BAD_ACCESS/SIGSEGV.  Matches print live to the console.  Read-only:
opens the syslog service and never touches device state.

Usage (from the repo root):
    python lab/tools/portal/crash_watch.py --duration 43200
"""
from __future__ import annotations

import argparse
import asyncio
import json
import pathlib
import re
import sys
import time

# syslog messages carry emoji (e.g. U+1F512) that cp1252 consoles cannot
# encode; a UnicodeEncodeError here would kill a 12 h watch mid-run.
try:
    sys.stdout.reconfigure(errors="replace")
except (AttributeError, ValueError):
    pass

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import _common as C  # noqa: E402

PATTERN = re.compile(
    r"webcontent|reportcrash|\bjetsam|exc_bad_access|sigsegv|sigbus|"
    r"com\.apple\.webkit|termination reason|crashed|received signal",
    re.I,
)


def _line(entry) -> str:
    ts = getattr(entry, "timestamp", None)
    hms = ts.strftime("%H:%M:%S.%f")[:-3] if ts else "--:--:--.---"
    image = getattr(entry, "image_name", "?") or "?"
    pid = getattr(entry, "pid", "?")
    msg = getattr(entry, "message", "") or ""
    return f"{hms} {image}[{pid}] {msg}"


async def run(args) -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.os_trace import OsTraceService

    C.ensure_dirs()
    path = C.log_file("at7-crash-watch", "jsonl")
    handle = path.open("w", encoding="utf-8")
    print(f"crash watch -> {path} (duration {args.duration}s)", flush=True)

    ld = await create_using_usbmux(serial=args.udid)
    svc = OsTraceService(ld)
    await svc.connect()
    t_end = time.time() + args.duration
    total = shown = 0
    try:
        async for entry in svc.syslog():
            total += 1
            if time.time() > t_end:
                break
            msg = getattr(entry, "message", "") or ""
            image = getattr(entry, "image_name", "") or ""
            if not PATTERN.search(msg) and not PATTERN.search(image):
                continue
            rec = {
                "ts": entry.timestamp.isoformat()
                if getattr(entry, "timestamp", None)
                else None,
                "image": image,
                "pid": getattr(entry, "pid", None),
                "msg": msg,
            }
            handle.write(json.dumps(rec, ensure_ascii=False) + "\n")
            handle.flush()
            shown += 1
            print(_line(entry), flush=True)
    except asyncio.CancelledError:
        pass
    finally:
        handle.close()
        print(f"done: {shown} matches / {total} lines -> {path}", flush=True)
    return 0


def main() -> int:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--duration", type=int, default=43200)
    p.add_argument("--udid", default=None)
    args = p.parse_args()
    return asyncio.run(run(args))


if __name__ == "__main__":
    sys.exit(main())
