"""Phase 10 — case-variant domain bypass attempt on the purplebuddy denylist.

APFS is case-insensitive: /var/Preferences/com.apple.PurpleBuddy.plist IS
/var/Preferences/com.apple.purplebuddy.plist. If lockdownd's denylist string-
matches the domain case-sensitively, a case-variant write lands in the same
host-level file CFPreferences falls back to.

  A) RSD set SetupDone=True domain=com.apple.PurpleBuddy -> allowed?
  B) read back via canonical domain (both endpoints)
  C) parity: classic USB set domain=None key=SetupDone (was it ever tested?)
  D) syslog watch for wifid/purplebuddy/stickersd reactions + one
     activation_state post; MAD sanity

Evidence: lab/logs/phase10_case_variant.txt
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
LOG = BASE / "phase10_case_variant.txt"
lines: list[str] = []

KEEP = (
    "purplebuddy", "isSetupCompleted", "stickersd", "setup", "springboard",
    "buddy", "hello", "transition", "prohibited",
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
    log(f"phase 10 case variant {dt.datetime.now().isoformat(timespec='seconds')}")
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

    rsd = await userspace_tunnel.establish_userspace_rsd(serial=SERIAL)
    try:
        # ---- A) case-variant write ----
        log("=== A) RSD set SetupDone domain=com.apple.PurpleBuddy ===")
        for variant in ("com.apple.PurpleBuddy", "COM.APPLE.PURPLEBUDDY", "com.apple.purpleBuddy"):
            try:
                r = await asyncio.wait_for(
                    rsd.set_value(True, domain=variant, key="SetupDone"), timeout=10
                )
                log(f"  domain={variant}: {fmt(r)}")
            except Exception as e:  # noqa: BLE001
                log(f"  domain={variant}: {type(e).__name__}: {str(e)[:220]}")

        # ---- B) canonical read-back, both endpoints ----
        log("=== B) canonical read-back ===")
        for domain in ("com.apple.purplebuddy", None):
            try:
                v = await asyncio.wait_for(rsd.get_value(domain=domain, key="SetupDone"), timeout=10)
                log(f"  rsd get domain={domain}: {fmt(v)}")
            except Exception as e:  # noqa: BLE001
                log(f"  rsd get domain={domain}: {type(e).__name__}: {str(e)[:200]}")
            try:
                v = await asyncio.wait_for(d.get_value(domain=domain, key="SetupDone"), timeout=10)
                log(f"  classic get domain={domain}: {fmt(v)}")
            except Exception as e:  # noqa: BLE001
                log(f"  classic get domain={domain}: {type(e).__name__}: {str(e)[:200]}")

        # ---- C) classic set domain=None parity ----
        log("=== C) classic set domain=None SetupDone (parity) ===")
        try:
            r = await asyncio.wait_for(d.set_value(True, domain=None, key="SetupDone"), timeout=10)
            log(f"  classic set None: {fmt(r)}")
        except Exception as e:  # noqa: BLE001
            log(f"  classic set None: {type(e).__name__}: {str(e)[:250]}")

        # ---- D) stir + watch ----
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

    try:
        ma = MobileActivationService(d)
        r = await asyncio.wait_for(ma.send_command("GetActivationStateRequest", ""), timeout=10)
        log(f"=== MAD state: {fmt(r)}")
    except Exception as e:  # noqa: BLE001
        log(f"=== MAD state: {type(e).__name__}: {e}")

    stop.set()
    await asyncio.sleep(1.0)
    task.cancel()
    try:
        await task
    except (asyncio.CancelledError, Exception):  # noqa: BLE001
        pass

    (BASE / f"phase10-syslog-{ts}.jsonl").write_text("\n".join(syslog_lines), encoding="utf-8")
    hits = [ln for ln in syslog_lines if any(k.lower() in ln.lower() for k in KEEP)]
    log(f"syslog: {len(syslog_lines)} lines, {len(hits)} hits")
    for ln in hits[:80]:
        log("  | " + ln[:230])
    log("done")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
