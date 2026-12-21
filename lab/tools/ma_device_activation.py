"""POST the tunnel ActivationInfo value to albert deviceActivation, notes-style.

The reference client uses requests with data={"activation-info": plist bytes},
which form-encodes. We try that exactly, plus a plist-wrapped variant.
"""
from __future__ import annotations

import json
import pathlib
import plistlib
import sys
import time

import requests

ROOT = pathlib.Path(__file__).resolve().parents[2]
ACT_URL = "https://albert.apple.com/deviceservices/deviceActivation"
UA = "iOS Device Activator (MobileActivation-20 built on Jan 15 2012 at 19:07:28)"

d = sorted((ROOT / "lab" / "snapshots").glob("tunnel-flow-*"))[-1]
v = plistlib.loads((d / "activation_info_value.plist").read_bytes())
plist_bytes = plistlib.dumps(v)
print("snapshot", d.name, "activation-info plist", len(plist_bytes), "B")

out = d / "device_activation_attempts"
out.mkdir(exist_ok=True)

attempts = []

# 1. exact notes shape: form-encoded activation-info
try:
    r = requests.post(ACT_URL, data={"activation-info": plist_bytes},
                      headers={"Accept": "application/xml", "User-Agent": UA,
                               "Expect": "100-continue"}, timeout=45)
    attempts.append(("form", r.status_code, dict(r.headers), r.content))
except Exception as e:  # noqa: BLE001
    attempts.append(("form", -1, {}, repr(e).encode()))

# 2. plist body with activation-info key as bytes
try:
    body = plistlib.dumps({"activation-info": plist_bytes})
    r = requests.post(ACT_URL, data=body,
                      headers={"Content-Type": "application/x-apple-plist",
                               "Accept": "application/xml", "User-Agent": UA,
                               "Expect": "100-continue"}, timeout=45)
    attempts.append(("plist", r.status_code, dict(r.headers), r.content))
except Exception as e:  # noqa: BLE001
    attempts.append(("plist", -1, {}, repr(e).encode()))

for name, st, hd, body in attempts:
    fn = out / f"{name}.bin"
    fn.write_bytes(body)
    print(f"== {name}: HTTP {st} len={len(body)} ctype={hd.get('Content-Type') or hd.get('content-type')} "
          f"server={hd.get('Server')}")
    print("   head:", body[:400])

# 3. raw plist again for the record (already known 403)
print("\n[*] saved to", out)
