"""Test the cheapest L6 "skip": flip lockdownd's activation flags, then ask for a
service that is only exposed after activation.

If lockdownd trusted its own stored key, setting ActivationState=Activated would
unlock installation_proxy/springboardservices. If it re-derives state from
mobileactivationd, the readback stays Unactivated and the service stays refused.

Everything is restored at the end. No record is submitted, no daemon is patched.
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

REFUSED_BEFORE = (
    "com.apple.installation_proxy",
    "com.apple.springboardservices",
    "com.apple.mobilegestalt",
)


async def read(ld, key):
    try:
        return await asyncio.wait_for(ld.get_value(key=key), timeout=8)
    except Exception as e:  # noqa: BLE001
        return f"<{type(e).__name__}: {e}>"


async def try_service(ld, name: str, timeout: float = 6.0):
    try:
        svc = await asyncio.wait_for(ld.start_lockdown_service(name), timeout=timeout)
        try:
            return {"service": name, "started": True}
        finally:
            try:
                await svc.close()
            except Exception:  # noqa: BLE001
                pass
    except Exception as e:  # noqa: BLE001
        return {"service": name, "started": False, "error": f"{type(e).__name__}: {e}"}


async def amain() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    C.ensure_dirs()
    rows = []
    ld = await create_using_usbmux()
    try:
        before = {
            "ActivationState": await read(ld, "ActivationState"),
            "BrickState": await read(ld, "BrickState"),
            "ActivationStateAcknowledged": await read(ld, "ActivationStateAcknowledged"),
        }
        print(f"[*] before: {before}")

        print("\n== baseline service access ==")
        for name in REFUSED_BEFORE:
            r = await try_service(ld, name)
            rows.append({"phase": "baseline", **r})
            print(f"  {name:<36} started={r['started']} {r.get('error', '')[:100]}")

        print("\n== SetValue ActivationState=Activated, BrickState=False ==")
        for key, value in (("ActivationState", "Activated"), ("BrickState", False)):
            try:
                await asyncio.wait_for(ld.set_value(value, key=key), timeout=8)
                print(f"  SET {key} accepted")
            except Exception as e:  # noqa: BLE001
                print(f"  SET {key} refused: {type(e).__name__}: {e}")
            rows.append({"phase": "set", "key": key, "readback": await read(ld, key)})
            print(f"      readback: {rows[-1]['readback']!r}")

        print("\n== service access immediately after the flip ==")
        for name in REFUSED_BEFORE:
            r = await try_service(ld, name)
            rows.append({"phase": "after-set", **r})
            print(f"  {name:<36} started={r['started']} {r.get('error', '')[:100]}")

        # Restore the two keys we touched.
        for key, value in (("ActivationState", "Unactivated"),
                           ("BrickState", True),
                           ("ActivationStateAcknowledged", False)):
            try:
                await asyncio.wait_for(ld.set_value(value, key=key), timeout=8)
            except Exception:  # noqa: BLE001
                pass
        after = {
            "ActivationState": await read(ld, "ActivationState"),
            "BrickState": await read(ld, "BrickState"),
            "ActivationStateAcknowledged": await read(ld, "ActivationStateAcknowledged"),
        }
        print(f"\n[*] after restore: {after}")

        out = C.SNAPSHOTS / f"lockdown-skip-{C.stamp()}.json"
        out.write_text(json.dumps({"before": before, "after": after, "rows": rows}, indent=2, default=str),
                       encoding="utf-8")
        print(f"[*] evidence: {out}")
        return 0
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass


if __name__ == "__main__":
    raise SystemExit(asyncio.run(amain()))
