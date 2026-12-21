"""Schema probe for the ActivationRecord wrapper and its 'ARS' key.

The capital-A wrapper produced 'Request contains invalid key: ARS' without us
sending ARS. Minimal shapes isolate whether ARS is expected, forbidden, or a
branch selector.

Evidence: lab/snapshots/ma-ars-<stamp>.json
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
    evidence: dict = {"started": C.now_iso(), "cases": []}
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

        # Shape functions: produce a serialized plist per case using the session.
        def shapes(record: dict) -> list[tuple[str, bytes]]:
            out = []

            def add(label, obj):
                try:
                    out.append((label, plistlib.dumps(obj)))
                except Exception:  # noqa: BLE001
                    pass

            add("AR empty", {"ActivationRecord": {}})
            add("AR ARS empty", {"ActivationRecord": {"ARS": b""}})
            add("AR ARS 8", {"ActivationRecord": {"ARS": b"\x00" * 8}})
            add("AR ARS 64", {"ActivationRecord": {"ARS": b"\x00" * 64}})
            add("AR ARS 256", {"ActivationRecord": {"ARS": b"\x00" * 256}})
            add("AR token", {"ActivationRecord": {"AccountToken": record["AccountToken"]}})
            add("AR token+xml", {"ActivationRecord": {"AccountToken": record["AccountToken"],
                                                      "AccountTokenXML": record["AccountTokenXML"]}})
            add("AR token+sig", {"ActivationRecord": {"AccountToken": record["AccountToken"],
                                                      "AccountTokenSignature": record["AccountTokenSignature"]}})
            add("AR full", {"ActivationRecord": dict(record)})
            add("AR full+ARS", {"ActivationRecord": dict(record, ARS=b"\x00" * 256)})
            add("top ARS", {"ARS": b"\x00" * 256})
            add("top full+ARS", dict(record, ARS=b"\x00" * 256))
            return out

        labels = [label for label, _ in shapes(act.build_record(ld.udid, serial, "0" * 8))]
        for label in labels:
            session = await act.open_session(ld, post_activation=False)
            if session is None:
                evidence["cases"].append({"label": label, "skip": "session"})
                continue
            key, cert = act.rsa_key_and_cert()
            record = act.build_record(ld.udid, serial, act.randomness_of(session),
                                      key=key, cert=cert, token_extra=ident)
            payload = dict(shapes(record))[label]
            t0 = time.monotonic()
            result = await act.send(ld, {"Command": "HandleActivationInfoWithSessionRequest", "Value": payload})
            row = {"label": label, "ms": int((time.monotonic() - t0) * 1000),
                   "innermost": act.innermost(result),
                   "raw": str(result.get("Error", ""))[:700]}
            evidence["cases"].append(row)
            print(f"  {label:<18} {row['ms']:>5}ms  {row['innermost'][:70]}")
        evidence["state_after"] = {k: await ld.get_value(key=k) for k in ("ActivationState", "BrickState")}
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    out = C.SNAPSHOTS / f"ma-ars-{C.stamp()}.json"
    out.write_text(json.dumps(evidence, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
