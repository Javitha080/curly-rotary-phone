"""Phase 6 — forge the 64-bit state of com.apple.mobile.lockdown.activation_state
(iOS 27.2+ SetNotificationState, held while the connection is open, auto-resets on
close), post the notification, and watch syslog for what SpringBoard/Setup/
lockdownd/mobileactivationd do when told to re-evaluate.

Sequence:
  syslog pump (classic USB) -> baseline GetNotificationState reads ->
  SetNotificationState(activation_state, 1) -> PostNotification -> hold 20s ->
  read state back -> close (state resets to 0) -> filtered syslog report.

Read-only except the notification state/post (reversible: resets on close).
Evidence: lab/logs/notif-state-*.jsonl + .summary.json
"""
from __future__ import annotations

import asyncio
import json
import time
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.remote import userspace_tunnel  # noqa: E402
from pymobiledevice3.services.notification_proxy import RemoteNotificationProxyService  # noqa: E402
from pymobiledevice3.services.syslog import SyslogService  # noqa: E402

SERIAL = "00008101-001A20C201FA001E"
OUT = Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs")

KEEP = (
    "activation", "setup", "springboard", "lockdown", "notify",
    "budd", "hactivation", "lockstate", "keybag", "skipped", "hello",
)

STATE_NAMES = [
    "com.apple.mobile.lockdown.activation_state",
    "com.apple.springboard.lockstate",
    "com.apple.mobile.lockdown.pairing_session_active",
    "com.apple.mobile.keybagd.first_unlock",
    "com.apple.system.clock_set",
    "com.apple.mobile.notification_proxy.remote",
]


async def main() -> int:
    d = await create_using_usbmux()
    ts = time.strftime("%Y%m%d-%H%M%S")
    OUT.mkdir(parents=True, exist_ok=True)
    logfile = OUT / f"notif-state-{ts}.jsonl"

    lines: list[str] = []
    stop = asyncio.Event()

    async def pump():
        svc = SyslogService(d)
        try:
            async for line in svc.watch():
                lines.append(line if isinstance(line, str) else repr(line))
                if stop.is_set():
                    break
        except Exception as e:  # noqa: BLE001
            lines.append(f"<syslog stream ended: {type(e).__name__}: {e}>")

    task = asyncio.create_task(pump())
    await asyncio.sleep(3)

    results: dict = {"states_before": {}, "states_after": {}}
    rsd = await userspace_tunnel.establish_userspace_rsd(serial=SERIAL)
    try:
        async with RemoteNotificationProxyService(rsd) as np:
            # baseline states
            for name in STATE_NAMES:
                try:
                    st = await asyncio.wait_for(np.notify_get_state(name), timeout=8)
                    results["states_before"][name] = st
                    print(f"  state before {name} = {st}")
                except Exception as e:  # noqa: BLE001
                    results["states_before"][name] = f"ERR {type(e).__name__}: {str(e)[:150]}"
                    print(f"  state before {name} -> {results['states_before'][name]}")

            # forge activation_state = 1 and post it
            target = "com.apple.mobile.lockdown.activation_state"
            try:
                await asyncio.wait_for(np.notify_set_state(target, 1), timeout=8)
                print("  SetNotificationState(activation_state, 1) sent")
                results["set_state"] = "sent"
            except Exception as e:  # noqa: BLE001
                results["set_state"] = f"ERR {type(e).__name__}: {e}"
                print(f"  set_state -> {results['set_state']}")

            await asyncio.sleep(1)
            try:
                await asyncio.wait_for(np.notify_post(target), timeout=8)
                print("  PostNotification(activation_state) sent")
                results["post"] = "sent"
            except Exception as e:  # noqa: BLE001
                results["post"] = f"ERR {type(e).__name__}: {e}"
                print(f"  post -> {results['post']}")

            # hold the state while listeners react
            await asyncio.sleep(20)

            try:
                st = await asyncio.wait_for(np.notify_get_state(target), timeout=8)
                results["states_after"][target] = st
                print(f"  state after hold {target} = {st}")
            except Exception as e:  # noqa: BLE001
                results["states_after"][target] = f"ERR {type(e).__name__}: {e}"
                print(f"  state after -> {results['states_after'][target]}")
        # connection closed here -> device resets state to 0
        print("  connection closed (device resets state to 0)")
        await asyncio.sleep(3)  # capture post-close reactions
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

    stop.set()
    await asyncio.sleep(1.0)
    task.cancel()
    try:
        await task
    except (asyncio.CancelledError, Exception):  # noqa: BLE001
        pass

    with logfile.open("w", encoding="utf-8") as f:
        for ln in lines:
            f.write(ln + "\n")

    hits = [ln for ln in lines if any(k.lower() in ln.lower() for k in KEEP)]
    print(f"\ncaptured {len(lines)} syslog lines -> {logfile}")
    print(f"{len(hits)} keyword hits:")
    for ln in hits[:120]:
        print("   ", ln[:230])

    (OUT / f"notif-state-{ts}.summary.json").write_text(
        json.dumps({"ts": ts, "results": results, "total": len(lines), "hits": len(hits)},
                   indent=2, default=str),
        encoding="utf-8",
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
