"""sv_dump.py: re-run V1 (factory envelope) and V2 (factory XML field) POSTs
and save the full buddyml bodies for inspection.
"""
from __future__ import annotations

import datetime as dt
import pathlib
import plistlib
import sys

import requests

ROOT = pathlib.Path(__file__).resolve().parents[2]
NOTES = ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))

import activation as act  # noqa: E402

ACT_URL = "https://albert.apple.com/deviceservices/deviceActivation"
UA = "iOS Device Activation (MobileActivation-592.103.2)"
HDRS = {"Accept": "application/xml", "User-Agent": UA, "Expect": "100-continue"}
STAMP = dt.datetime.now().strftime("%Y%m%d-%H%M%S")


async def main() -> int:
    ld = await act.connect()
    for name, formkey in (("V1", "activation-info"), ("V2", "ActivationInfoXML")):
        cres = await act.send(ld, {"Command": "CreateActivationInfoRequest",
                                   "Options": {"FactoryActivation": True}})
        if "Error" in cres:
            print(name, "create failed:", act.innermost(cres))
            continue
        cval = cres["Value"]
        payload = ({formkey: plistlib.dumps(cval)} if formkey == "activation-info"
                   else {formkey: cval["ActivationInfoXML"]})
        r = requests.post(ACT_URL, data=payload, headers=HDRS, timeout=30)
        out = ROOT / "lab" / "pulled" / f"sv-{name}-body-{STAMP}.bin"
        out.write_bytes(r.content)
        print(f"{name}: HTTP {r.status_code} {len(r.content)} B -> {out.name}")
        print(r.content.decode("utf-8", "replace")[:900])
        print("-" * 60)
    try:
        await ld.close()
    except Exception:  # noqa: BLE001
        pass
    return 0


if __name__ == "__main__":
    raise SystemExit(act.run(main()))
