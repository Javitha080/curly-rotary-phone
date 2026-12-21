"""Phase 12 — flip data_ark ActivationState/BrickState via domain=None.

lockdownd's domain=None store is /var/root/Library/Lockdown/data_ark.plist —
the exact store MAD reads for GetActivationStateRequest (MAD's own
data_ark_set writes it). phase7/10 proved domain=None writes are NOT
denylisted (SetupDone landed and persisted). ActivationState/BrickState may
or may not be in the key denylist — measure it.

  A) baseline reads: ActivationState, BrickState, ActivationStateContext,
     LastActivated, SerialNumber (store-identity check)
  B) RSD set domain=None ActivationState=Activated + BrickState=False
  C) read back both endpoints + MAD GetActivationStateRequest
  D) post activation_state -> SpringBoard re-query -> syslog watch for
     "MobileActivation says the device is:" (the phase10 oracle line)
  E) MAD sanity after

Evidence: lab/logs/phase12_ark_flip.txt + phase12-syslog-*.jsonl
"""
from __future__ import annotations

import asyncio
import datetime as dt
import pathlib
import time
import warnings

warnings.filterwarnings("ignore")

from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.remote import userspace_tunnel
from pymobiledevice3.services.mobile_activation import MobileActivationService
from pymobiledevice3.services.notification_proxy import RemoteNotificationProxyService
from pymobiledevice3.services.syslog import SyslogService

SERIAL = "00008101-001A20C201FA001E"
BASE = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs")
LOG = BASE / "phase12_ark_flip.txt"
lines: list[str] = []

KEEP = (
    "MobileActivation says", "bricked", "purplebuddy-default", "Activating Setup",
    "activation", "Setup", "springboard", "hello",
)


def log(s: str) -> None:
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8")


def fmt(obj) -> str:
    if isinstance(obj, dict):
        return repr({k: obj[k] for k in list(obj)[:10]})[:500]
    return repr(obj)[:500]


async def main() -> int:
    ts = time.strftime("%Y%m%d-%H%M%S")
    log(f"phase 12 ark flip {dt.datetime.now().isoformat(timespec='seconds')}")
    d = await create_using_usbmux(serial=SERIAL)

    syslog_lines: list[str] = []
    stop = asyncio.Event()

    async def pump():
        svc = SyslogService(d)
        try:
            async for line in svc.watch():
                syslog_lines.append(line if isinstance(line, str) else repr(line))
                if stop.is_set():
                    break
        except Exception as e:  # noqa: BLE001
            syslog_lines.append(f"<syslog ended: {type(e).__name__}: {e}>")

    task = asyncio.create_task(pump())
    await asyncio.sleep(3)

    rsd = await userspace_tunnel.establish_userspace_rsd(serial=SERIAL)
    try:
        log("=== A) baseline domain=None reads ===")
        for key in ("ActivationState", "BrickState", "ActivationStateContext",
                    "LastActivated", "SerialNumber", "SetupDone"):
            for name, get in (("rsd", rsd.get_value), ("classic", d.get_value)):
                try:
                    v = await asyncio.wait_for(get(domain=None, key=key), timeout=10)
                    log(f"  {name} get {key}: {fmt(v)}")
                except Exception as e:  # noqa: BLE001
                    log(f"  {name} get {key}: {type(e).__name__}: {str(e)[:180]}")

        log("=== B) RSD set domain=None ===")
        for key, val in (("ActivationState", "Activated"), ("BrickState", False)):
            try:
                r = await asyncio.wait_for(
                    rsd.set_value(val, domain=None, key=key), timeout=10
                )
                log(f"  rsd set {key}={val!r}: {fmt(r)}")
            except Exception as e:  # noqa: BLE001
                log(f"  rsd set {key}={val!r}: {type(e).__name__}: {str(e)[:250]}")

        log("=== C) read back + MAD ===")
        for key in ("ActivationState", "BrickState"):
            for name, get in (("rsd", rsd.get_value), ("classic", d.get_value)):
                try:
                    v = await asyncio.wait_for(get(domain=None, key=key), timeout=10)
                    log(f"  {name} get {key}: {fmt(v)}")
                except Exception as e:  # noqa: BLE001
                    log(f"  {name} get {key}: {type(e).__name__}: {str(e)[:180]}")
        try:
            ma = MobileActivationService(d)
            r = await asyncio.wait_for(ma.send_command("GetActivationStateRequest", ""), timeout=10)
            log(f"  MAD GetActivationState: {fmt(r)}")
        except Exception as e:  # noqa: BLE001
            log(f"  MAD: {type(e).__name__}: {e}")

        log("=== D) post activation_state, hold 20s ===")
        try:
            async with RemoteNotificationProxyService(rsd) as np:
                await asyncio.wait_for(
                    np.notify_post("com.apple.mobile.lockdown.activation_state"), timeout=8
                )
                log("  posted")
        except Exception as e:  # noqa: BLE001
            log(f"  post: {type(e).__name__}: {e}")
        await asyncio.sleep(20)
    finally:
        for attr in ("close", "disconnect"):
            fn = getattr(rsd, attr, None)
            if callable(fn):
                try:
                    r = fn()
                    if asyncio.iscoroutine(r):
                        await r
                except Exception:
                    pass
                break

    log("=== E) MAD sanity after ===")
    try:
        ma = MobileActivationService(d)
        r = await asyncio.wait_for(ma.send_command("GetActivationStateRequest", ""), timeout=10)
        log(f"  MAD: {fmt(r)}")
    except Exception as e:  # noqa: BLE001
        log(f"  MAD: {type(e).__name__}: {e}")
    try:
        v = await asyncio.wait_for(d.get_value(domain=None, key="ActivationState"), timeout=10)
        log(f"  classic domain=None ActivationState: {fmt(v)}")
    except Exception as e:  # noqa: BLE001
        log(f"  classic: {type(e).__name__}: {e}")

    stop.set()
    await asyncio.sleep(1.0)
    task.cancel()
    try:
        await task
    except (asyncio.CancelledError, Exception):  # noqa: BLE001
        pass

    (BASE / f"phase12-syslog-{ts}.jsonl").write_text("\n".join(syslog_lines), encoding="utf-8")
    hits = [ln for ln in syslog_lines if any(k.lower() in ln.lower() for k in KEEP)]
    log(f"syslog: {len(syslog_lines)} lines, {len(hits)} hits")
    for ln in hits[:80]:
        log("  | " + ln[:240])
    log("done")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
