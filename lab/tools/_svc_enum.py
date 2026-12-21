"""Enumerate lockdownd's advertised service dict + probe activation/XPC names."""
from __future__ import annotations

import asyncio
import json
import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402


async def amain() -> int:
    import pymobiledevice3.lockdown as lk
    from pymobiledevice3.lockdown import create_using_usbmux

    # static: how does this pymobiledevice3 expose the service list?
    src = pathlib.Path(lk.__file__).read_text(encoding="utf-8")
    names = sorted(set(re.findall(r"def (\w*service\w*)\(", src)))
    print("lockdown.py service methods:", names)

    ld = await create_using_usbmux()
    out: dict = {"methods": names}
    try:
        # raw lockdownd GetValue of every interesting key
        for key in ("Services", "TotalHostAvailableServices", "ProductVersion"):
            try:
                out[f"gv:{key}"] = str(await ld.get_value(key=key))[:400]
            except Exception as e:  # noqa: BLE001
                out[f"gv:{key}"] = f"{type(e).__name__}: {e}"

        getter = getattr(ld, "all_services", None) or getattr(ld, "get_services", None)
        if getter:
            res = getter()
            if asyncio.iscoroutine(res):
                res = await res
            out["all_services"] = sorted(res) if not isinstance(res, dict) else sorted(res)

        # probe the XPC command names over the plist channel (recognized vs unknown)
        xpc_names = [
            "UnbrickDeviceXPC", "RecerityDeviceXPC", "RequestReactivationXPC",
            "CopySalvageStateXPC", "CopyUCRTXPC", "PerformMigrationXPC",
            "CreateActivationInfoXPCV2", "HandleActivationInfoXPCV2",
            "IssueUCRTXPC", "CollectionPerformedXPC",
        ]
        from pymobiledevice3.services.mobile_activation import MobileActivationService
        svc = MobileActivationService(ld)
        xpc = {}
        for n in xpc_names:
            try:
                r = await asyncio.wait_for(svc.send_command(n), timeout=8)
                err = str(r.get("Error", ""))[:200] if isinstance(r, dict) else str(r)[:200]
            except Exception as e:  # noqa: BLE001
                err = f"{type(e).__name__}: {e}"
            known = "unknown command" not in err
            xpc[n] = {"known": known, "resp": err}
            print(f"  {'[+]' if known else '[ ]'} {n:<32} {err[:140]}")
        out["xpc_names"] = xpc
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    p = C.SNAPSHOTS / f"svc-enum-{C.stamp()}.json"
    p.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
    print("evidence:", p)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
