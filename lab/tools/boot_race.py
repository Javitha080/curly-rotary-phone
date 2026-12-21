"""Single-process boot race: catch mobileactivationd's unconditional main()
property dump ('should_hactivate: %s') during a reboot.

Sequence:
  1. connect + verify UDID
  2. open syslog relay and start streaming (file, flushed per line)
  3. send diagnostics Restart over a second connection
  4. keep reading old stream until it dies
  5. hammer create_using_usbmux every 0.15s until device returns
  6. StartService syslog immediately, keep streaming 75s
  7. analyze: should_hactivate line, earliest mobileactivationd lines,
     first-line ts vs reconnect ts (buffer evidence)

Everything is wrapped so any failure prints a full traceback (the previous
capture died silently).
"""
from __future__ import annotations

import os

import asyncio
import pathlib
import re
import sys
import time
import traceback

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.diagnostics import DiagnosticsService  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
OUT = pathlib.Path("lab/logs/boot-race.log")


def note(msg: str) -> None:
    stamp = time.strftime("%H:%M:%S", time.localtime())
    print(f"[{stamp}] {msg}", flush=True)


async def stream(ld, fh, tag: str, seconds: float, stats: dict) -> None:
    svc = SyslogService(ld)
    t0 = time.time()
    async for line in svc.watch():
        if time.time() - t0 >= seconds:
            break
        if isinstance(line, bytes):
            line = line.decode("utf-8", "replace")
        stats["n"] += 1
        fh.write(f"{stats['n']:07d} {time.strftime('%H:%M:%S', time.localtime())}"
                 f".{int((time.time() % 1) * 1000):03d} [{tag}] {line}\n")
        if stats["n"] % 3000 == 0:
            fh.flush()
        if "should_hactivate" in line:
            stats["hit"] = line
            fh.flush()
            note(f"!!! HIT: {line.strip()[:250]}")


async def amain() -> int:
    OUT.parent.mkdir(parents=True, exist_ok=True)
    stats = {"n": 0, "hit": None}
    with OUT.open("w", encoding="utf-8", errors="replace") as fh:
        # 1. initial connect
        ld = await create_using_usbmux(serial=UDID, connection_type="USB")
        udid = await ld.get_value(key="UniqueDeviceID")
        assert udid == UDID, f"wrong device {udid}"
        note(f"connected, udid ok ({udid})")

        # 2. start relay BEFORE reboot
        note("starting initial relay stream")
        stream_task = asyncio.ensure_future(stream(ld, fh, "pre", 15.0, stats))
        await asyncio.sleep(2.0)

        # 3. restart over second connection
        ld2 = await create_using_usbmux(serial=UDID, connection_type="USB")
        try:
            await asyncio.wait_for(DiagnosticsService(ld2).restart(), timeout=10)
            note("Restart sent")
        except Exception as e:  # noqa: BLE001
            note(f"restart call ended: {type(e).__name__}: {str(e)[:100]}")
        finally:
            try:
                await ld2.close()
            except Exception:  # noqa: BLE001
                pass

        # 4. old stream dies with the device
        try:
            await asyncio.wait_for(stream_task, timeout=30)
            note("initial stream ended normally")
        except asyncio.TimeoutError:
            stream_task.cancel()
            note("initial stream still alive 30s after restart? cancelling")
        except Exception as e:  # noqa: BLE001
            note(f"initial stream error: {type(e).__name__}: {str(e)[:100]}")
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

        # 5. hammer reconnect
        t_reconnect = None
        ld = None
        t0 = time.time()
        while time.time() - t0 < 150:
            try:
                ld = await create_using_usbmux(serial=UDID, connection_type="USB")
                t_reconnect = time.time()
                note(f"reconnected after {time.time()-t0:.1f}s")
                break
            except Exception:  # noqa: BLE001
                await asyncio.sleep(0.15)
        if ld is None:
            note("DEVICE NEVER CAME BACK")
            return 1

        # 6. stream post-reboot window
        try:
            await stream(ld, fh, "post", 75.0, stats)
            note("post stream ended")
        except Exception as e:  # noqa: BLE001
            note(f"post stream error: {type(e).__name__}: {str(e)[:150]}")
        finally:
            try:
                await ld.close()
            except Exception:  # noqa: BLE001
                pass

        fh.flush()
        note(f"total {stats['n']} lines, hit={bool(stats['hit'])}")

    # 7. analyze
    text = OUT.read_text(encoding="utf-8", errors="replace")
    for pat in ("should_hactivate", "is_internal_build", "has_baseband:",
                "device_type:", "device_class:"):
        hits = [l for l in text.splitlines() if pat in l]
        print(f"\n== {pat}: {len(hits)} hit(s)")
        for h in hits[:6]:
            print("   ", h[:280])
    # earliest mobileactivationd lines in post window
    post_lines = [l for l in text.splitlines() if "[post]" in l
                  and "mobileactivationd" in l]
    print(f"\n== post-window mobileactivationd lines: {len(post_lines)}")
    for l in post_lines[:12]:
        print("   ", l[:260])
    # first post line overall
    posts = [l for l in text.splitlines() if "[post]" in l]
    if posts:
        print(f"\n== first post line: {posts[0][:260]}")
        print(f"== last  post line: {posts[-1][:200]}")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(asyncio.run(amain()))
    except SystemExit:
        raise
    except BaseException:  # noqa: BLE001
        traceback.print_exc()
        raise SystemExit(2)
