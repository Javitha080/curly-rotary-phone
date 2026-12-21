"""Phase 9 — write the denylisted setup keys into purplebuddy's OWN domain over
the RSD endpoint (no denylist observed there), and stir consumers.

  A) baseline reads: domain=com.apple.purplebuddy {SetupDone, SetupFinishedAllSteps}
     via USB classic + RSD (does the domain/key exist yet?)
  B) RSD set_value True for both keys in com.apple.purplebuddy (+ a few known
     purplebuddy progress keys) -> read back both endpoints
  C) USB classic set attempt (denylist parity: key-level across domains?)
  D) syslog watch: purplebuddy/Setup flow changes, wifid isSetupCompleted,
     stickersd; post activation_state once to stir lockdownd readers
  E) MAD sanity

Evidence: lab/logs/phase9_purplebuddy.txt + syslog jsonl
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
LOG = BASE / "phase9_purplebuddy.txt"
lines: list[str] = []

DOMAIN = "com.apple.purplebuddy"
KEYS = ("SetupDone", "SetupFinishedAllSteps")
EXTRA_KEYS = ("WizardCompleted", "SetupAutoInstall", "LastSetupVersion")
KEEP = (
    "purplebuddy", "setup", "stickersd", "isSetupCompleted", "springboard",
    "activation", "buddy", "hello", "transition", "root",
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
    log(f"phase 9 purplebuddy {dt.datetime.now().isoformat(timespec='seconds')}")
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

    # ---- A) baseline reads ----
    log("=== A) baseline reads, domain=com.apple.purplebuddy ===")
    for key in KEYS + EXTRA_KEYS:
        try:
            v = await asyncio.wait_for(d.get_value(domain=DOMAIN, key=key), timeout=10)
            log(f"  classic get {key}: {fmt(v)}")
        except Exception as e:  # noqa: BLE001
            log(f"  classic get {key}: {type(e).__name__}: {str(e)[:200]}")

    rsd = await userspace_tunnel.establish_userspace_rsd(serial=SERIAL)
    try:
        # ---- B) RSD writes ----
        log("=== B) RSD set_value in com.apple.purplebuddy ===")
        for key in KEYS:
            try:
                r = await asyncio.wait_for(
                    rsd.set_value(True, domain=DOMAIN, key=key), timeout=10
                )
                log(f"  rsd set {key}=True: {fmt(r)}")
            except Exception as e:  # noqa: BLE001
                log(f"  rsd set {key}: {type(e).__name__}: {str(e)[:250]}")
            try:
                v = await asyncio.wait_for(rsd.get_value(domain=DOMAIN, key=key), timeout=10)
                log(f"    rsd read back: {fmt(v)}")
            except Exception as e:  # noqa: BLE001
                log(f"    rsd read back: {type(e).__name__}: {str(e)[:200]}")

        # ---- D) stir ----
        log("=== D) post activation_state, hold 15s ===")
        try:
            async with RemoteNotificationProxyService(rsd) as np:
                await asyncio.wait_for(
                    np.notify_post("com.apple.mobile.lockdown.activation_state"), timeout=8
                )
                log("  posted")
        except Exception as e:  # noqa: BLE001
            log(f"  post: {type(e).__name__}: {e}")
        await asyncio.sleep(15)

        # ---- classic read of purplebuddy keys (shared store?) ----
        log("=== B2) USB classic read of purplebuddy keys after RSD write ===")
        for key in KEYS:
            try:
                v = await asyncio.wait_for(d.get_value(domain=DOMAIN, key=key), timeout=10)
                log(f"  classic get {key}: {fmt(v)}")
            except Exception as e:  # noqa: BLE001
                log(f"  classic get {key}: {type(e).__name__}: {str(e)[:200]}")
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

    # ---- C) classic set attempt (denylist parity) ----
    log("=== C) USB classic set attempt (expect denylist) ===")
    try:
        r = await asyncio.wait_for(d.set_value(True, domain=DOMAIN, key="SetupDone"), timeout=10)
        log(f"  classic set SetupDone: {fmt(r)}")
    except Exception as e:  # noqa: BLE001
        log(f"  classic set SetupDone: {type(e).__name__}: {str(e)[:300]}")

    # ---- E) MAD sanity ----
    try:
        ma = MobileActivationService(d)
        r = await asyncio.wait_for(ma.send_command("GetActivationStateRequest", ""), timeout=10)
        log(f"=== E) MAD state: {fmt(r)}")
    except Exception as e:  # noqa: BLE001
        log(f"=== E) MAD state: {type(e).__name__}: {e}")

    stop.set()
    await asyncio.sleep(1.0)
    task.cancel()
    try:
        await task
    except (asyncio.CancelledError, Exception):  # noqa: BLE001
        pass

    (BASE / f"phase9-syslog-{ts}.jsonl").write_text("\n".join(syslog_lines), encoding="utf-8")
    hits = [ln for ln in syslog_lines if any(k.lower() in ln.lower() for k in KEEP)]
    log(f"syslog: {len(syslog_lines)} lines, {len(hits)} hits")
    for ln in hits[:90]:
        log("  | " + ln[:230])
    log("done")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
