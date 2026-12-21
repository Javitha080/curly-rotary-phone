"""Stream the device's live syslog to a file.

Two log services exist on this device and they are not interchangeable:

  * ``com.apple.syslog_relay`` -- the classic plain-text stream.  This is the
    one that works for live capture; ``OsTraceService.syslog()`` (StartActivity)
    is refused outright, the device closes the connection before the reply.
  * ``com.apple.os_trace_relay`` -- only used here for ``PidList``, so process
    names can be resolved offline.

Each line is written as ``<seq> <HH:MM:SS.mmm> <raw syslog line>``.

Run in the background, reproduce the UI gesture on the device, then read the
output file.

Usage:
  python lab\\tools\\ui_syslog.py --seconds 300 --out lab\\logs\\ui-swipe.jsonl
  python lab\\tools\\ui_syslog.py --procs SpringBoard,Setup
"""
from __future__ import annotations

import os

import argparse
import asyncio
import json
import pathlib
import sys
import time
import traceback

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.os_trace import OsTraceService  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")  # iPhone 12, A14 -- pin, 2nd phone can hijack


async def amain(seconds: int, out: str, proc_filter: str | None) -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    # PidList comes from os_trace_relay; the *stream* comes from the classic
    # syslog_relay -- OsTraceService.syslog() is refused by this device
    # (StartActivity closes the connection immediately).
    names: dict[int, str] = {}
    try:
        pl = await OsTraceService(ld).get_pid_list()
        payload = pl.get("Payload", pl)
        names = {
            int(pid): (m.get("ProcessName") if isinstance(m, dict) else str(m))
            for pid, m in payload.items()
        }
    except Exception as exc:  # noqa: BLE001
        print(f"!! PidList failed: {type(exc).__name__}: {exc}")
    print(f"== {len(names)} processes; streaming for {seconds}s -> {out}")

    svc = SyslogService(ld)
    try:

        want = None
        if proc_filter:
            want = {w.strip().lower() for w in proc_filter.split(",")}

        path = pathlib.Path(out)
        path.parent.mkdir(parents=True, exist_ok=True)
        t0 = time.time()
        n = 0
        wrote = 0
        with path.open("w", encoding="utf-8", errors="replace") as fh:
            fh.write(f"# pidlist {json.dumps(names, sort_keys=True)}\n")
            fh.flush()
            # classic syslog_relay yields plain text lines, already vis()-decoded.
            # Keep them verbatim; only prefix with a sequence and local receive
            # time so a later grep can be ordered and correlated with a gesture.
            #
            # The relay tears the connection down after roughly a minute of
            # streaming, so reconnect until --seconds elapses rather than
            # treating the first drop as the end of the capture.
            attempt = 0
            while time.time() - t0 < seconds:
                attempt += 1
                try:
                    async for line in svc.watch():
                        if time.time() - t0 > seconds:
                            break
                        if isinstance(line, bytes):
                            line = line.decode("utf-8", "replace")
                        n += 1
                        if want is not None and not any(w in line.lower() for w in want):
                            continue
                        fh.write(
                            f"{n:07d} {time.strftime('%H:%M:%S', time.localtime())}"
                            f".{int((time.time() % 1) * 1000):03d} {line}\n"
                        )
                        wrote += 1
                        if n % 5000 == 0:
                            fh.flush()
                            print(f"   ... {n} lines, {time.time()-t0:.0f}s", flush=True)
                except Exception as exc:  # noqa: BLE001
                    fh.flush()
                    print(f"   relay dropped (attempt {attempt}): "
                          f"{type(exc).__name__} -- reconnecting", flush=True)
                    try:
                        await ld.close()
                    except Exception:  # noqa: BLE001
                        pass
                    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
                    svc = SyslogService(ld)
                    await asyncio.sleep(0.5)
                finally:
                    fh.flush()
        print(f"== done, {n} read / {wrote} written in {time.time()-t0:.0f}s -> {path}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    return 0


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--seconds", type=int, default=300)
    ap.add_argument("--out", default=None)
    ap.add_argument("--procs", default=None,
                    help="comma list of process names to keep (default: all)")
    a = ap.parse_args()
    out = a.out or str(C.LOGS / f"ui-syslog-{C.stamp()}.jsonl")
    try:
        sys.exit(asyncio.run(amain(a.seconds, out, a.procs)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
