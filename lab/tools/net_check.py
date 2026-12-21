"""net_check.py - device is now on Wi-Fi + USB. Read the IP from lockdownd
over USB, then attempt a network lockdown connection (create_using_tcp) and
one read-only MAD command over it. Read-only, single-threaded.
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402


async def amain() -> int:
    C.ensure_dirs()
    snap: dict = {}
    ld = await act.connect()
    try:
        for k in ("IPAddress", "WiFiAddress", "SubnetMask", "Router",
                  "ActivationState", "BrickState", "ProductVersion"):
            try:
                snap[k] = await ld.get_value(key=k)
            except Exception as e:  # noqa: BLE001
                snap[k] = f"<{type(e).__name__}: {e}>"
        print("usb lockdownd:", json.dumps(snap, default=str, indent=2))

        ip = snap.get("IPAddress")
        if not isinstance(ip, str) or not ip:
            print("[!] no IPAddress from lockdownd")
            return 1

        # network lockdown
        try:
            from pymobiledevice3.lockdown import create_using_tcp
            nld = await create_using_tcp(ip, port=62078)
        except Exception as e:  # noqa: BLE001
            print(f"[!] create_using_tcp({ip}): {type(e).__name__}: {e}")
            snap["tcp"] = f"<{type(e).__name__}: {e}>"
            (C.SNAPSHOTS / f"net-check-{C.stamp()}.json").write_text(
                json.dumps(snap, indent=2, default=str), encoding="utf-8")
            return 0
        try:
            snap["tcp_device_name"] = getattr(nld, "device_name", None)
            # try one MAD command over the network channel
            try:
                resp = await act.command(nld, "GetActivationStateRequest")
                snap["tcp_mad"] = act.innermost(resp)
                snap["tcp_mad_value"] = resp.get("Value")
            except Exception as e:  # noqa: BLE001
                snap["tcp_mad"] = f"<{type(e).__name__}: {e}>"
            # try a previously-prohibited service over TCP
            for svc in ("com.apple.mobile.installation_proxy",
                        "com.apple.mobile.house_arrest"):
                try:
                    conn = await nld.start_lockdown_service(svc)
                    snap[f"tcp_svc_{svc}"] = "OFFERED"
                    try:
                        await conn.close()
                    except Exception:  # noqa: BLE001
                        pass
                except Exception as e:  # noqa: BLE001
                    snap[f"tcp_svc_{svc}"] = f"<{type(e).__name__}: {e}>"
            print("tcp channel:", json.dumps(
                {k: v for k, v in snap.items() if k.startswith("tcp")},
                default=str, indent=2))
        finally:
            try:
                await nld.close()
            except Exception:  # noqa: BLE001
                pass
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    path = C.SNAPSHOTS / f"net-check-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
