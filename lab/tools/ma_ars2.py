"""Final WithSession shapes: ActivationRecord + sibling ARS, and identity-free record.

Evidence: lab/snapshots/ma-ars2-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import sys
import time

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402


async def amain() -> int:
    C.ensure_dirs()
    ld = await act.connect()
    out: dict = {"started": C.now_iso(), "cases": []}
    try:
        probe = await act.open_session(ld, post_activation=False)
        if probe is None:
            print("session failed")
            return 1
        bb = probe.inner.get("BasebandRequestInfo") or {}
        ident = {k: bb[k] for k in ("InternationalMobileEquipmentIdentity",
                                    "InternationalMobileEquipmentIdentity2",
                                    "MobileEquipmentIdentifier") if bb.get(k)}
        serial = probe.inner.get("DeviceID", {}).get("SerialNumber")

        labels = [
            "AR+sibling-ARS-zeros",
            "AR+sibling-ARS-empty",
            "AR+sibling-ARS-plist",
            "ARS-only-record",
            "ARS-only-zeros",
            "no-identity record",
            "no-sig record",
        ]
        for label in labels:
            session = await act.open_session(ld, post_activation=False)
            if session is None:
                out["cases"].append({"label": label, "skip": "session"})
                continue
            key, cert = act.rsa_key_and_cert()
            extra = ident if label != "no-identity record" else {}
            record = act.build_record(ld.udid, serial, act.randomness_of(session),
                                      key=key, cert=cert, token_extra=extra)
            if label == "AR+sibling-ARS-zeros":
                payload = plistlib.dumps({"ActivationRecord": record, "ARS": b"\x00" * 256})
            elif label == "AR+sibling-ARS-empty":
                payload = plistlib.dumps({"ActivationRecord": record, "ARS": b""})
            elif label == "AR+sibling-ARS-plist":
                payload = plistlib.dumps({"ActivationRecord": record,
                                          "ARS": plistlib.dumps({"x": "y"})})
            elif label == "ARS-only-record":
                payload = plistlib.dumps({"ARS": record})
            elif label == "ARS-only-zeros":
                payload = plistlib.dumps({"ARS": b"\x00" * 256})
            elif label == "no-sig record":
                record.pop("AccountTokenSignature", None)
                payload = plistlib.dumps(record)
            else:
                payload = plistlib.dumps(record)
            t0 = time.monotonic()
            result = await act.send(ld, {"Command": "HandleActivationInfoWithSessionRequest", "Value": payload})
            row = {"label": label, "ms": int((time.monotonic() - t0) * 1000),
                   "innermost": act.innermost(result), "raw": str(result.get("Error", ""))[:600]}
            out["cases"].append(row)
            print(f"  {label:<22} {row['ms']:>5}ms  {row['innermost'][:74]}")
        out["state_after"] = {k: await ld.get_value(key=k) for k in ("ActivationState", "BrickState")}
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    path = C.SNAPSHOTS / f"ma-ars2-{C.stamp()}.json"
    path.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
