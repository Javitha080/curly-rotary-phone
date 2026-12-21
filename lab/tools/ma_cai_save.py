"""ma_cai_save.py - request CreateActivationInfoRequest (FactoryActivation=true)
and save the FULL ActivationInfoXML + full response to a file (prior snapshot
truncated raw at 1200 chars). Read-only w.r.t. device state.
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402


async def amain() -> int:
    C.ensure_dirs()
    ld = await act.connect()
    try:
        result = await act.send(ld, {
            "Command": "CreateActivationInfoRequest",
            "Options": {"FactoryActivation": True},
        })
        print("innermost:", act.innermost(result))
        value = result.get("Value") if isinstance(result, dict) else None
        if not isinstance(value, dict) or "ActivationInfoXML" not in value:
            print("NO XML:", str(result)[:800])
            return 1

        xml = value["ActivationInfoXML"]
        raw_path = C.SNAPSHOTS / "factory-activationinfo.xml"
        raw_path.write_bytes(xml)
        print(f"xml bytes: {len(xml)} -> {raw_path}")

        p = plistlib.loads(xml)
        print(f"keys ({len(p)}): {sorted(p.keys())}")
        for k in sorted(p):
            v = p[k]
            if isinstance(v, bytes):
                print(f"  {k}: <data {len(v)}B> {v[:24].hex()}...")
            else:
                print(f"  {k}: {str(v)[:220]}")

        # also save the non-XML value dict (minus xml) for structure
        slim = {k: (f"<xml {len(xml)}B>" if k == "ActivationInfoXML" else v)
                for k, v in value.items()}
        meta_path = C.SNAPSHOTS / "factory-activationinfo-meta.json"
        meta_path.write_text(json.dumps(slim, indent=2, default=str), encoding="utf-8")
        print(f"meta: {meta_path}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
