"""Probe host reachability of mobileactivationd's bridge XPC surface.

`bridge_init_server` / `com.apple.mobileactivationd.bridge` dispatch
PerformMigrationXPC and UnbrickDeviceXPC, which are not on the lockdown
command table. This tool only *opens* services; it sends nothing.

Usage:
    python lab/tools/bridge_probe.py
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

BRIDGE = "com.apple.mobileactivationd.bridge"
CONTROLS = ["com.apple.mobileactivationd", "com.apple.mobileactivationd.lockdown"]


async def amain() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux

    out = {"services": [], "open": {}, "errors": {}}
    ld = await create_using_usbmux()
    try:
        getter = getattr(ld, "get_services", None)
        services = await getter() if getter else {}
        if isinstance(services, dict):
            names = sorted(services)
            detail = services
        else:
            names = sorted(str(x) for x in services)
            detail = {}
        out["services"] = names
        print(f"[*] {len(names)} lockdown services")
        for n in names:
            if "activation" in n or "bridge" in n:
                print(f"    {n}  {detail.get(n, '') if detail else ''}")

        for name in [BRIDGE] + CONTROLS:
            try:
                svc = await asyncio.wait_for(ld.start_lockdown_service(name), timeout=12)
                out["open"][name] = type(svc).__name__
                print(f"[+] OPEN  {name} -> {type(svc).__name__}")
                close = getattr(svc, "close", None)
                if close:
                    try:
                        await close()
                    except Exception:  # noqa: BLE001
                        pass
            except Exception as e:  # noqa: BLE001
                out["errors"][name] = f"{type(e).__name__}: {e}"
                print(f"[-] FAIL  {name} -> {type(e).__name__}: {e}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    p = C.SNAPSHOTS / f"bridge-probe-{C.stamp()}.json"
    p.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {p}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
