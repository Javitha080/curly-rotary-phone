"""Inspect the fetched personalized DDI manifest against the target device IDs."""
from __future__ import annotations

import hashlib
import json
import pathlib
import plistlib

DDI = pathlib.Path(__file__).resolve().parents[1] / "pulled" / "ddi"
MANIFEST = DDI / "BuildManifest.plist"
IMAGE = DDI / "Image.dmg"

m = plistlib.loads(MANIFEST.read_bytes())
ids = m["BuildIdentities"]
pairs = sorted(set((str(i.get("ApBoardID")), str(i.get("ApChipID"))) for i in ids))
print("build", m.get("ProductBuildVersion"), "version", m.get("ProductVersion"), "identities", len(ids))
print("pairs", pairs)
print("identity keys sample", sorted(ids[0].keys()))
match = [i for i in ids if int(i.get("ApBoardID", "0"), 0) == 0x0C and int(i.get("ApChipID", "0"), 0) == 0x8101]
print("matches board=0x0C chip=0x8101:", len(match))
for i in match[:3]:
    print("identity keys:", sorted(i.keys()))
    print("info:", i.get("Info"))
    man = i.get("Manifest", {})
    printable = {}
    for k, v in man.items():
        printable[k] = {kk: (vv.hex() if isinstance(vv, (bytes, bytearray)) else vv) for kk, vv in v.items()}
    print("manifest:", json.dumps(printable, indent=1)[:5000])
img = IMAGE.read_bytes()
print("image bytes", len(img), "sha384", hashlib.sha384(img).hexdigest())
print("image head", img[:32].hex())
tc = (DDI / "Image.dmg.trustcache").read_bytes()
print("trustcache", len(tc), "head", tc[:32].hex())
