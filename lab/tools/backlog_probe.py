"""Probe: does syslog_relay replay a backlog (historical lines) after connect?

1. Retry lockdown connect until device is back (max 90s).
2. Stream 45s to a file.
3. Analyze: earliest line timestamp vs connect time (backlog evidence),
   'should_hactivate' hit, mobileactivationd line count.
"""
from __future__ import annotations

import os

import asyncio
import pathlib
import re
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
OUT = pathlib.Path("lab/logs/backlog-probe.log")

LINE_RE = re.compile(r"\d+\s+\d\d:\d\d:\d\d\.\d\d\d\s+(.*)")


async def amain() -> int:
    OUT.parent.mkdir(parents=True, exist_ok=True)
    t_connect = None
    ld = None
    for attempt in range(45):
        try:
            ld = await create_using_usbmux(serial=UDID, connection_type="USB")
            t_connect = time.time()
            print(f"[+] connected after {attempt} retries "
                  f"({time.strftime('%H:%M:%S')})", flush=True)
            break
        except Exception as e:  # noqa: BLE001
            print(f"    retry {attempt}: {type(e).__name__}", flush=True)
            await asyncio.sleep(2.0)
    if ld is None:
        print("[-] device never came back")
        return 1

    n = 0
    mad = 0
    hact_lines: list[str] = []
    first_ts = None
    last_ts = None
    t0 = time.time()
    try:
        svc = SyslogService(ld)
        async for line in svc.watch():
            if time.time() - t0 >= 45:
                break
            if isinstance(line, bytes):
                line = line.decode("utf-8", "replace")
            n += 1
            m = LINE_RE.search(line)
            ts = None
            if m:
                # "Dec 11 05:47:15 iPhone ..." -> time portion
                parts = line.split()
                for i, p in enumerate(parts):
                    if re.fullmatch(r"\d\d:\d\d:\d\d", p):
                        ts = p
                        break
            if ts:
                if first_ts is None:
                    first_ts = (ts, line[:150])
                last_ts = (ts, line[:150])
            if "should_hactivate" in line:
                hact_lines.append(line[:300])
            if "mobileactivationd" in line:
                mad += 1
                if mad <= 8:
                    print(f"  MAD: {line[:200]}", flush=True)
            if n % 5000 == 0:
                print(f"  ... {n} lines, {time.time()-t0:.0f}s", flush=True)
    except Exception as e:  # noqa: BLE001
        print(f"stream ended: {type(e).__name__}: {str(e)[:120]}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    conn_clock = time.strftime("%H:%M:%S", time.localtime(t_connect))
    print(f"\n[=] connect at {conn_clock}; streamed {n} lines in "
          f"{time.time()-t0:.0f}s; mobileactivationd lines={mad}")
    if first_ts:
        print(f"[=] first line ts {first_ts[0]}: {first_ts[1]}")
        print(f"[=] last  line ts {last_ts[0]}: {last_ts[1]}")
        # backlog evidence: first line's HH:MM:SS earlier than connect by >3s
        fh, fm, fs = map(int, first_ts[0].split(":"))
        ch, cm, cs = map(int, conn_clock.split(":"))
        delta = (ch * 3600 + cm * 60 + cs) - (fh * 3600 + fm * 60 + fs)
        print(f"[=] first-line vs connect delta = {delta}s "
              f"({'BACKLOG' if delta > 3 else 'live-only'})")
    if hact_lines:
        print("[!] SHOULD_HACTIVATE FOUND:")
        for l in hact_lines:
            print("   ", l)
    else:
        print("[=] no should_hactivate line in window")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(amain()))
