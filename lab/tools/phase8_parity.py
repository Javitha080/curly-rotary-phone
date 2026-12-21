"""Phase 8 — verify where the RSD-written SetupDone/SetupFinishedAllSteps values
landed and whether any consumer reacts.

  A) USB classic lockdown read (same keys, same domains) -> shared store?
  B) fresh RSD session read -> persisted beyond the writing session?
  C) syslog watch for consumer reactions: wifid isSetupCompleted, Setup app,
     SpringBoard transitions; post activation_state once to stir listeners.
  D) MAD sanity (expected still Unactivated)

Evidence: lab/logs/phase8_parity.txt + syslog jsonl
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
LOG = BASE / "phase8_parity.txt"
lines: list[str] = []

KEEP = (
    "isSetupCompleted", "setup", "springboard", "activation", "budd",
    "hello", "lockstate", "mobileactivation", "transition", "root",
)


def log(s: str) -> None:
    print(s, flush=True)
    lines.append(s)
    LOG.write_text("\n".join(lines) + "\n", encoding="utf-8")


def fmt(obj) -> str:
    if isinstance(obj, dict):
        return repr({k: obj[k] for k in list(obj)[:8]})[:400]
    return repr(obj)[:400]


async def main() -> int:
    ts = time.strftime("%Y%m%d-%H%M%S")
    log(f"phase 8 parity {dt.datetime.now().isoformat(timespec='seconds')}")
    d = await create_using_usbmux()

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

    # ---- A) USB classic reads ----
    log("=== A) USB classic lockdown reads ===")
    for domain in (None, "com.apple.mobile.lockdown"):
        for key in ("SetupDone", "SetupFinishedAllSteps"):
            try:
                v = await asyncio.wait_for(d.get_value(domain=domain, key=key), timeout=10)
                log(f"  classic get {key} domain={domain}: {fmt(v)}")
            except Exception as e:  # noqa: BLE001
                log(f"  classic get {key} domain={domain}: {type(e).__name__}: {str(e)[:250]}")

    # ---- B) fresh RSD session reads ----
    log("=== B) fresh RSD session reads ===")
    rsd = await userspace_tunnel.establish_userspace_rsd(serial=SERIAL)
    try:
        for domain in (None, "com.apple.mobile.lockdown"):
            for key in ("SetupDone", "SetupFinishedAllSteps"):
                try:
                    v = await asyncio.wait_for(rsd.get_value(domain=domain, key=key), timeout=10)
                    log(f"  rsd get {key} domain={domain}: {fmt(v)}")
                except Exception as e:  # noqa: BLE001
                    log(f"  rsd get {key} domain={domain}: {type(e).__name__}: {str(e)[:250]}")

        # ---- C) stir listeners: post activation_state, hold, watch ----
        log("=== C) post activation_state, hold 15s for consumer reactions ===")
        try:
            async with RemoteNotificationProxyService(rsd) as np:
                await asyncio.wait_for(
                    np.notify_post("com.apple.mobile.lockdown.activation_state"), timeout=8
                )
                log("  posted activation_state")
        except Exception as e:  # noqa: BLE001
            log(f"  post: {type(e).__name__}: {e}")
        await asyncio.sleep(15)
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

    # ---- D) MAD sanity ----
    try:
        ma = MobileActivationService(d)
        r = await asyncio.wait_for(ma.send_command("GetActivationStateRequest", ""), timeout=10)
        log(f"=== D) MAD state: {fmt(r)}")
    except Exception as e:  # noqa: BLE001
        log(f"=== D) MAD state: {type(e).__name__}: {e}")

    stop.set()
    await asyncio.sleep(1.0)
    task.cancel()
    try:
        await task
    except (asyncio.CancelledError, Exception):  # noqa: BLE001
        pass

    (BASE / f"phase8-syslog-{ts}.jsonl").write_text(
        "\n".join(syslog_lines), encoding="utf-8"
    )
    hits = [ln for ln in syslog_lines if any(k.lower() in ln.lower() for k in KEEP)]
    log(f"syslog: {len(syslog_lines)} lines, {len(hits)} hits")
    for ln in hits[:100]:
        log("  | " + ln[:230])
    log("done")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
