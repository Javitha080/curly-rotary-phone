"""Try a real lockdown session over Wi-Fi TCP using the existing USB pair record.

If the device permits Wi-Fi lockdown pre-activation, prints ActivationState and
the service list; otherwise prints the precise failure (TLS alert, pairing
error, or service refusal).

Evidence: lab/snapshots/wifi-lockdown-session-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_tcp  # noqa: E402

PAIR = pathlib.Path(r"C:\ProgramData\Apple\Lockdown\<DEVICE_UDID>.plist")
HOST = "192.168.8.102"


async def amain() -> int:
    snap: dict = {"host": HOST, "started": C.now_iso()}
    record = plistlib.loads(PAIR.read_bytes())
    snap["pair_keys"] = sorted(record)
    try:
        ld = await create_using_tcp(HOST, pair_record=record, autopair=False, keep_alive=False)
    except Exception as exc:  # noqa: BLE001
        snap["connect_error"] = f"{type(exc).__name__}: {exc}"
        print("connect failed:", snap["connect_error"])
    else:
        try:
            snap["udid"] = ld.udid
            for key in ("ActivationState", "ProductType", "ProductVersion", "BuildVersion",
                        "SerialNumber", "UniqueDeviceID", "BrickState"):
                try:
                    snap[key] = await asyncio.wait_for(ld.get_value(key=key), timeout=8)
                except Exception as exc:  # noqa: BLE001
                    snap[key] = f"<{type(exc).__name__}: {exc}>"
            try:
                snap["services"] = sorted(await asyncio.wait_for(ld.get_service_list(), timeout=8))
            except Exception as exc:  # noqa: BLE001
                snap["services"] = f"<{type(exc).__name__}: {exc}>"
        finally:
            try:
                await ld.close()
            except Exception:  # noqa: BLE001
                pass
        print(json.dumps(snap, indent=2, default=str)[:2500])
    path = C.SNAPSHOTS / f"wifi-lockdown-session-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
