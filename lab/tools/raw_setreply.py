"""Raw SetValue/RemoveValue replies (full dict, no exception masking).

Sends the request dicts straight through service.send_recv_plist so every
reply field (any finegrained detail string lockdownd attaches) is captured.
Snapshot: lab/snapshots/raw-setreply-<stamp>.json
"""
from __future__ import annotations
import os

import asyncio, json, pathlib, sys, time, traceback
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402
from pymobiledevice3.lockdown import create_using_usbmux  # noqa: E402

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
CANON = "com.apple.purplebuddy"


def log(m):
    print(f"[{time.strftime('%H:%M:%S')}] {m}", flush=True)


async def send(ld, msg):
    try:
        return await ld.service.send_recv_plist(msg)
    except Exception as exc:  # noqa: BLE001
        return {"_exc": f"{type(exc).__name__}: {exc}"}


async def amain() -> int:
    C.ensure_dirs()
    ld = await create_using_usbmux(serial=UDID, connection_type="USB")
    label = getattr(ld, "label", "xe0n.probe")
    ev: dict = {}
    try:
        base = {"Label": label}

        ev["set_gate"] = await send(ld, {**base, "Request": "SetValue",
                                         "Domain": CANON, "Key": "SetupDone", "Value": False})
        log(f"set SetupDone=False -> {ev['set_gate']!r}")

        ev["set_gate2"] = await send(ld, {**base, "Request": "SetValue",
                                          "Domain": CANON, "Key": "SetupDone", "Value": True})
        log(f"set SetupDone=True -> {ev['set_gate2']!r}")

        ev["set_ctrl"] = await send(ld, {**base, "Request": "SetValue",
                                         "Domain": CANON, "Key": "Xe0nWritabilityProbe", "Value": True})
        log(f"set control -> {ev['set_ctrl']!r}")

        ev["rm_gate"] = await send(ld, {**base, "Request": "RemoveValue",
                                        "Domain": CANON, "Key": "SetupDone"})
        log(f"remove SetupDone -> {ev['rm_gate']!r}")

        ev["rm_ctrl"] = await send(ld, {**base, "Request": "RemoveValue",
                                        "Domain": CANON, "Key": "Xe0nWritabilityProbe"})
        log(f"remove control -> {ev['rm_ctrl']!r}")

        # re-arm control for cleanliness
        ev["rearm"] = await send(ld, {**base, "Request": "SetValue",
                                      "Domain": CANON, "Key": "Xe0nWritabilityProbe", "Value": True})
        ev["final_sd"] = await send(ld, {**base, "Request": "GetValue",
                                         "Domain": CANON, "Key": "SetupDone"})
        log(f"final SetupDone -> {ev['final_sd']!r}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"raw-setreply-{C.stamp()}.json"
        p.write_text(json.dumps(ev, indent=2, default=str), encoding="utf-8")
        log(f"saved {p}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(asyncio.run(asyncio.wait_for(amain(), timeout=120)))
    except Exception:  # noqa: BLE001
        traceback.print_exc()
        sys.exit(1)
