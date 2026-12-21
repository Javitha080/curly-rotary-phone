"""Hunt for the live 'ucrt_enforced' / production-status DeviceTree properties via diagnostics_relay."""
import os

import asyncio
import json

from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.diagnostics import DiagnosticsService

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")

NEEDLES = ("ucrt", "production", "security", "hactivation")


def scan(obj, path=""):
    hits = []
    if isinstance(obj, dict):
        for k, v in obj.items():
            kp = f"{path}/{k}"
            if any(n in str(k) for n in NEEDLES):
                hits.append((kp, v))
            hits.extend(scan(v, kp))
    elif isinstance(obj, list):
        for i, v in enumerate(obj):
            hits.extend(scan(v, f"{path}[{i}]"))
    return hits


def describe(res):
    if not isinstance(res, dict):
        return f"repr={repr(res)[:300]}"
    keys = list(res.keys())[:12]
    return f"keys={keys}"


async def main():
    ld = await create_using_usbmux(serial=UDID)
    ds = DiagnosticsService(ld)
    queries = [
        {"ioclass": "IOPlatformExpertDevice"},
        {"ioclass": "AppleARMPlatform"},
        {"ioclass": "IOPlatformDevice"},
        {"name": "product"},
        {"plane": "IODeviceTree", "name": "chosen"},
        {"name": "chosen"},
    ]
    for kw in queries:
        try:
            res = await ds.ioregistry(**kw)
            hits = scan(res)
            print(f"== {kw} type={type(res).__name__} hits={len(hits)} {describe(res)}")
            for p, v in hits[:20]:
                print("   ", p, "=", v)
        except Exception as e:
            print("ERR", kw, type(e).__name__, e)


asyncio.run(main())
