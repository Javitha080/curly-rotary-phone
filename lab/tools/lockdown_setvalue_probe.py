"""Live lockdown probe v2: dump all values, then attempt SetValue correctly."""
from __future__ import annotations

import asyncio
import json
import time
import warnings
from pathlib import Path

warnings.filterwarnings("ignore")

from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

OUT = Path("lab/snapshots")
WANT = ("ActivationState", "BrickState", "ProductVersion", "ProductType",
        "DeviceClass", "UniqueDeviceID", "PasswordProtected", "WillSendUnactivatedError")


async def main() -> int:
    d = await create_using_usbmux()
    res: dict = {"ts": time.strftime("%Y%m%d-%H%M%S")}

    try:
        allv = d.all_values
        if asyncio.iscoroutine(allv):
            allv = await allv
        res["all_keys"] = sorted(allv.keys())
        print(f"== all_values: {len(allv)} keys ==")
        for k in WANT:
            print(f"  {k} = {allv.get(k, '<absent>')!r}")
            res[k] = allv.get(k, "<absent>")
    except Exception as e:  # noqa: BLE001
        print("all_values ERR", type(e).__name__, e)
        res["all_values_err"] = f"{type(e).__name__}: {e}"

    res["set_attempts"] = {}
    for key, val in (("ActivationState", "Activated"), ("BrickState", False)):
        try:
            r = await d.set_value(val, key=key)
            res["set_attempts"][key] = f"OK: {r!r}"
        except Exception as e:  # noqa: BLE001
            res["set_attempts"][key] = f"ERR {type(e).__name__}: {e}"
        print(f"  set {key}={val!r} -> {res['set_attempts'][key]}")

    res["after"] = {}
    try:
        for k in ("ActivationState", "BrickState"):
            v = await d.get_value(key=k)
            res["after"][k] = v if v else "<empty>"
            print(f"  after {k} = {res['after'][k]!r}")
    except Exception as e:  # noqa: BLE001
        res["after_err"] = f"{type(e).__name__}: {e}"

    p = OUT / f"lockdown-setvalue-{res['ts']}.json"
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(res, indent=2, default=str), encoding="utf-8")
    print(f"wrote {p}")
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
