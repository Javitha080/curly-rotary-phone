"""Reboot race v2: verify the device ACTUALLY drops off usbmux, then
reconnect the syslog relay the instant it returns.

Sequence:
  1. connect + verify UDID
  2. open syslog relay, stream 'pre' in background
  3. send diagnostics Restart over a second connection
  4. poll usbmux.list_devices() every 0.3s:
       - log every presence transition with timestamp
       - if continuously present >25s after Restart -> report NO REBOOT,
         keep polling a while longer (device may be slow)
  5. on absent->present transition: immediately create_using_usbmux +
     StartService syslog + stream 'post' for 100s
  6. analyze: should_hactivate / boot markers / earliest mad lines

All failures print full tracebacks.
"""
from __future__ import annotations

import os

import asyncio
import pathlib
import sys
import time
import traceback

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

from pymobiledevice3 import usbmux  # noqa: E402
from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.diagnostics import DiagnosticsService  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
OUT = pathlib.Path("lab/logs/boot-race2.log")


def note(msg: str) -> None:
    stamp = time.strftime("%H:%M:%S", time.localtime())
    print(f"[{stamp}] {msg}", flush=True)


async def present() -> bool:
    try:
        devs = await usbmux.list_devices()
    except Exception:  # noqa: BLE001
        return False
    return any(getattr(d, "serial", None) == UDID or
               (isinstance(d, dict) and d.get("SerialNumber") == UDID)
               for d in devs)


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
        if stats["n"] % 2000 == 0:
            fh.flush()
        if "should_hactivate" in line:
            stats["hit"] = line
            fh.flush()
            note(f"!!! HIT: {line.strip()[:250]}")


async def amain() -> int:
    OUT.parent.mkdir(parents=True, exist_ok=True)
    stats = {"n": 0, "hit": None}
    with OUT.open("w", encoding="utf-8", errors="replace") as fh:
        ld = await create_using_usbmux(serial=UDID, connection_type="USB")
        udid = await ld.get_value(key="UniqueDeviceID")
        assert udid == UDID, f"wrong device {udid}"
        note(f"connected, udid ok ({udid})")

        note("starting pre stream")
        pre_task = asyncio.ensure_future(stream(ld, fh, "pre", 200.0, stats))
        await asyncio.sleep(2.0)

        # sanity poll before restart
        assert await present(), "device not in usbmux before restart?"
        note("usbmux presence confirmed")

        ld2 = await create_using_usbmux(serial=UDID, connection_type="USB")
        try:
            await asyncio.wait_for(DiagnosticsService(ld2).restart(), timeout=10)
            note("Restart sent")
        except Exception as e:  # noqa: BLE001
            note(f"restart call ended: {type(e).__name__}: {str(e)[:120]}")
        finally:
            try:
                await ld2.close()
            except Exception:  # noqa: BLE001
                pass
        t_restart = time.time()

        # poll presence
        was_present = True
        t_gone = None
        t_back = None
        last_report = 0.0
        while time.time() - t_restart < 180:
            p = await present()
            now = time.time()
            if p != was_present:
                if not p:
                    t_gone = now
                    note(f"DEVICE GONE at +{now - t_restart:.1f}s")
                else:
                    t_back = now
                    note(f"DEVICE BACK at +{now - t_restart:.1f}s"
                         + (f" (absent {now - t_gone:.1f}s)" if t_gone else ""))
                    break
                was_present = p
            if now - last_report > 10:
                note(f"  ...still {'present' if p else 'absent'} at +{now - t_restart:.1f}s"
                     + (" (NO REBOOT yet)" if p and now - t_restart > 25 else ""))
                last_report = now
            await asyncio.sleep(0.3)

        if t_back is None:
            if not t_gone:
                note("DEVICE NEVER LEFT THE BUS -> restart had no effect")
                pre_task.cancel()
                return 3
            note("device gone but never came back within 180s")
            pre_task.cancel()
            return 1

        # stop pre stream (its connection is dead anyway)
        pre_task.cancel()
        try:
            await pre_task
        except (asyncio.CancelledError, Exception):  # noqa: BLE001
            pass
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

        # hammer reconnect immediately
        ld = None
        t0 = time.time()
        while time.time() - t0 < 120:
            try:
                ld = await create_using_usbmux(serial=UDID, connection_type="USB")
                note(f"lockdown reconnected {time.time() - t_back:.2f}s after usbmux return")
                break
            except Exception:  # noqa: BLE001
                await asyncio.sleep(0.1)
        if ld is None:
            note("lockdown never reconnected")
            return 1

        try:
            await stream(ld, fh, "post", 100.0, stats)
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

    text = OUT.read_text(encoding="utf-8", errors="replace")
    for pat in ("should_hactivate", "is_internal_build", "has_baseband:",
                "device_type:", "Unbrick requested", "short circuit"):
        hits = [l for l in text.splitlines() if pat in l]
        print(f"\n== {pat}: {len(hits)} hit(s)")
        for h in hits[:6]:
            print("   ", h[:280])

    posts = [l for l in text.splitlines() if "[post]" in l]
    mad = [l for l in posts if "mobileactivationd" in l]
    print(f"\n== post lines: {len(posts)}, mad lines: {len(mad)}")
    print("== first 10 mad lines:")
    for l in mad[:10]:
        print("   ", l[:270])
    if posts:
        print(f"== first post line: {posts[0][:260]}")
    # boot markers anywhere
    boots = [l for l in text.splitlines()
             if any(k in l for k in ("AppleARMPE", "kernel", "launchd[1]",
                                     "Started kernel", "Darwin"))][:5]
    print(f"\n== boot markers: {len(boots)}")
    for l in boots:
        print("   ", l[:240])
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(asyncio.run(amain()))
    except SystemExit:
        raise
    except BaseException:  # noqa: BLE001
        traceback.print_exc()
        raise SystemExit(2)
