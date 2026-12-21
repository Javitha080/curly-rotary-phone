"""Resilient syslog capture that survives a full device reboot.

Unlike ui_syslog.py (which dies if create_using_usbmux fails during the
reboot window), this retries the connection forever until --seconds elapses,
so it can catch mobileactivationd's unconditional startup property dump
(main(): 'should_hactivate: %s') at the earliest possible moment after USB
comes back.

Usage:
  python lab\\tools\\boot_capture.py --seconds 300 --out lab\\logs\\boot-hact.log
"""
from __future__ import annotations

import os

import argparse
import pathlib
import sys
import time
import traceback

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")  # iPhone 12 -- pinned, 2nd phone can hijack


def log(fh, msg: str) -> None:
    stamp = time.strftime("%H:%M:%S", time.localtime())
    fh.write(f"# {stamp} {msg}\n")
    fh.flush()
    print(f"[{stamp}] {msg}", flush=True)


async def amain(seconds: int, out: str) -> int:
    path = pathlib.Path(out)
    path.parent.mkdir(parents=True, exist_ok=True)
    deadline = time.time() + seconds
    n = 0
    connects = 0
    with path.open("w", encoding="utf-8", errors="replace") as fh:
        log(fh, f"capture start, window {seconds}s")
        while time.time() < deadline:
            ld = None
            try:
                ld = await create_using_usbmux(serial=UDID, connection_type="USB")
                connects += 1
                log(fh, f"connected (attempt {connects})")
                svc = SyslogService(ld)
                async for line in svc.watch():
                    if time.time() >= deadline:
                        break
                    if isinstance(line, bytes):
                        line = line.decode("utf-8", "replace")
                    n += 1
                    fh.write(
                        f"{n:07d} {time.strftime('%H:%M:%S', time.localtime())}"
                        f".{int((time.time() % 1) * 1000):03d} {line}\n"
                    )
                    if n % 2000 == 0:
                        fh.flush()
                # watch() returned normally (relay drop) -> quick reconnect
                log(fh, f"relay stream ended ({n} lines), reconnecting")
            except Exception as exc:  # noqa: BLE001
                log(fh, f"connect/stream {type(exc).__name__}: {str(exc)[:120]}")
                await _sleep(1.0, deadline)
            finally:
                if ld is not None:
                    try:
                        await ld.close()
                    except Exception:  # noqa: BLE001
                        pass
            await _sleep(0.3, deadline)
        log(fh, f"capture end, {n} lines, {connects} connects")
    print(f"== done -> {path}")
    return 0


async def _sleep(sec: float, deadline: float) -> None:
    import asyncio
    end = min(time.time() + sec, deadline)
    while time.time() < end:
        await asyncio.sleep(min(0.25, max(0.0, end - time.time())))


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--seconds", type=int, default=300)
    ap.add_argument("--out", default="lab/logs/boot-hact.log")
    a = ap.parse_args()
    try:
        import asyncio
        sys.exit(asyncio.run(amain(a.seconds, a.out)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
