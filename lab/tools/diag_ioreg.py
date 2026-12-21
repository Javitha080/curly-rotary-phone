"""Read the IODeviceTree plane and search it for activation/NVRAM keys.

IORegistry is still served by the diagnostics relay on 27.2.1. The NVRAM
options and boot-args appear in IODeviceTree; this dumps the plane, writes it,
and prints every key/value path containing activation, hactivation, brick,
boot-args, nvram or activation-lock.

Evidence: lab/pulled/ioreg-devicetree-<stamp>.json + lab/snapshots/diag-ioreg-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402
from pymobiledevice3.services.diagnostics import DiagnosticsService  # noqa: E402

NEEDLES = ("hactivation", "disable-hactivation", "boot-args", "brick", "activation",
           "nvram", "secure-boot", "amfi", "cs_enforcement", "activation-lock", "FMiP")


def walk(obj, path="", out=None):
    if out is None:
        out = []
    if isinstance(obj, dict):
        for k, v in obj.items():
            p = f"{path}/{k}" if path else str(k)
            if isinstance(v, (dict, list)):
                walk(v, p, out)
            else:
                out.append((p, v))
    elif isinstance(obj, list):
        for i, v in enumerate(obj):
            walk(v, f"{path}[{i}]", out)
    return out


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux()
    snap: dict = {"started": C.now_iso()}
    try:
        async with DiagnosticsService(ld) as diag:
            for label, kwargs in (
                ("plane:IODeviceTree", {"plane": "IODeviceTree"}),
                ("entry:options", {"name": "options"}),
                ("class:IODeviceTreeOption", {"ioclass": "IODeviceTreeOption"}),
            ):
                try:
                    res = await diag.ioregistry(**kwargs)
                    snap[label] = {"ok": True, "type": type(res).__name__,
                                   "len": len(res) if hasattr(res, "__len__") else None}
                    if res is not None:
                        out = C.ROOT / "lab" / "pulled" / f"ioreg-{label.replace(':','-')}-{C.stamp()}.json"
                        out.write_text(json.dumps(res, indent=1, default=str), encoding="utf-8")
                        snap[label]["path"] = str(out)
                        flat = walk(res)
                        hits = [(p, v) for p, v in flat
                                if any(n.lower() in p.lower() for n in NEEDLES)
                                or (isinstance(v, str) and any(n.lower() in v.lower() for n in NEEDLES))]
                        snap[label]["flat_count"] = len(flat)
                        snap[label]["hits"] = hits[:80]
                        print(f"== {label}: {len(flat)} leaves, {len(hits)} hits -> {out}")
                        for p, v in hits[:60]:
                            print(f"   {p}: {str(v)[:200]}")
                    else:
                        print(f"== {label}: None")
                except Exception as exc:  # noqa: BLE001
                    snap[label] = f"{type(exc).__name__}: {exc}"
                    print(f"== {label}: {snap[label]}")
    finally:
        await ld.close()
    path = C.SNAPSHOTS / f"diag-ioreg-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
