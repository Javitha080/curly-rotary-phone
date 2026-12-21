"""Dump diagnostics_relay All/IORegistry and look for activation/container context.

`All` returns the daemon's diagnostics dictionary; on an Unactivated device it
may include MobileActivation state and storage container identities. IORegistry
is pulled at the IODeviceTree plane and filtered for activation/backing keys.

Read-only.

Evidence: lab/snapshots/diag-all-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import sys
import time

sys.path.insert(0, "lab/tools")
import _common as C  # noqa: E402


async def main() -> int:
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.diagnostics import DiagnosticsService

    stamp = time.strftime("%Y%m%d-%H%M%S")
    snap: dict = {"ts": stamp}
    ld = await create_using_usbmux()
    try:
        async with DiagnosticsService(ld) as diag:
            snap["all"] = await diag.info("All")
            try:
                snap["ioreg"] = await diag.ioregistry(plane="IODeviceTree")
            except Exception as exc:  # noqa: BLE001
                snap["ioreg_exc"] = f"{type(exc).__name__}: {exc}"
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass

    def walk(obj, prefix="", depth=0):
        if depth > 4:
            return
        if isinstance(obj, dict):
            for k, v in obj.items():
                key = f"{prefix}.{k}" if prefix else str(k)
                if isinstance(v, (dict, list)):
                    walk(v, key, depth + 1)
                else:
                    text = str(v)
                    if any(t in key.lower() or t in text.lower() for t in
                           ("activ", "brick", "systemgroup", "backing", "container", "ucrt")):
                        snap.setdefault("hits", []).append({key: text[:300]})
        elif isinstance(obj, list):
            for i, v in enumerate(obj[:50]):
                walk(v, f"{prefix}[{i}]", depth + 1)

    walk(snap.get("all") or {})
    walk(snap.get("ioreg") or {})
    out = C.SNAPSHOTS / f"diag-all-{stamp}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print("hits:", json.dumps(snap.get("hits", [])[:20], indent=1)[:3000])
    print("all keys:", list((snap.get("all") or {}).keys()))
    print("[*] evidence:", out)
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(main()))
