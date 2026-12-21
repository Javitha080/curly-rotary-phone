#!/usr/bin/env python3
"""Options matrix for the activation record validator.

The notes only tested Options with UseFactoryCertificates=True. This probe
submits the same self-signed record with every plausible validator switch,
especially UseFactoryCertificates=False, to find out whether the factory
certificate / IMEI gate can be disabled from the host.

Each case opens its own session: layer 3 allows one record submission per
session. A successful case would change ActivationState; the probe checks the
state after every submission and saves the full response.
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]
NOTES = ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))

import activation as act  # noqa: E402

CASES: list[tuple[str, dict]] = [
    ("control: notes OPTIONS_SKIP", dict(act.OPTIONS_SKIP)),
    ("UseFactoryCertificates=False", {"UseFactoryCertificates": False}),
    ("factory=false + skip + no-enhanced",
     {"SkipActivationRandomnessCheck": True, "UseEnhancedValidation": False,
      "UseFactoryCertificates": False}),
    ("factory=false + skip only",
     {"SkipActivationRandomnessCheck": True, "UseFactoryCertificates": False}),
    ("factory=false + no-enhanced only",
     {"UseEnhancedValidation": False, "UseFactoryCertificates": False}),
    ("factory=false + test roots",
     {"UseEnhancedValidation": False, "UseFactoryCertificates": False,
      "SkipActivationRandomnessCheck": True, "AllowTestRoots": True}),
    ("factory=false + skip cert validation",
     {"UseEnhancedValidation": False, "UseFactoryCertificates": False,
      "SkipActivationRandomnessCheck": True, "SkipCertValidation": True}),
    ("AddTestRoots", {"AddTestRoots": True, "UseFactoryCertificates": False,
                      "UseEnhancedValidation": False, "SkipActivationRandomnessCheck": True}),
    ("AllowTestRoots only", {"AllowTestRoots": True}),
    ("UseDevelopmentCertificates", {"UseDevelopmentCertificates": True,
                                    "UseEnhancedValidation": False,
                                    "SkipActivationRandomnessCheck": True}),
    ("UseProductionCertificates=False",
     {"UseProductionCertificates": False, "UseEnhancedValidation": False,
      "SkipActivationRandomnessCheck": True}),
    ("SkipIMEIValidation", {"SkipIMEIValidation": True,
                            "UseEnhancedValidation": False,
                            "SkipActivationRandomnessCheck": True}),
    ("SkipBasebandCheck", {"SkipBasebandCheck": True,
                           "UseEnhancedValidation": False,
                           "SkipActivationRandomnessCheck": True}),
    ("SkipActivationTicket", {"SkipActivationTicket": True,
                              "UseEnhancedValidation": False,
                              "SkipActivationRandomnessCheck": True}),
    ("ActivationTicketOptional", {"ActivationTicketOptional": True,
                                  "UseEnhancedValidation": False,
                                  "SkipActivationRandomnessCheck": True}),
    ("IgnoreFactoryCertificates", {"IgnoreFactoryCertificates": True,
                                   "UseEnhancedValidation": False,
                                   "SkipActivationRandomnessCheck": True}),
    ("ValidateFactoryCertificates=False",
     {"ValidateFactoryCertificates": False, "UseEnhancedValidation": False,
      "SkipActivationRandomnessCheck": True}),
    ("FactoryCertificates=False", {"FactoryCertificates": False,
                                   "UseEnhancedValidation": False,
                                   "SkipActivationRandomnessCheck": True}),
]


async def state(ld) -> str:
    try:
        return (await act.command(ld, "GetActivationStateRequest"))["Value"]
    except Exception as e:  # noqa: BLE001
        return f"<{type(e).__name__}: {e}>"


async def main() -> int:
    device = json.loads((ROOT / "lab" / "device-info.json").read_text(encoding="utf-8"))
    udid = device["UniqueDeviceID"]
    serial = device["SerialNumber"]
    ld = await act.connect()
    rows = []
    try:
        print(f"[*] initial state: {await state(ld)}")
        # One key/cert for all records; the record is otherwise identical.
        key, cert = act.rsa_key_and_cert()
        for label, options in CASES:
            session = await act.open_session(ld)
            if session is None:
                print(f"  {label:<46} SESSION FAILED")
                rows.append({"case": label, "options": options, "result": "session failed"})
                continue
            randomness = act.randomness_of(session)
            record = act.build_record(udid, serial, randomness, key=key, cert=cert)
            result = await act.send(ld, {
                "Command": "HandleActivationInfoRequest",
                "Value": record,
                "Options": options,
            })
            err = act.innermost(result)
            current = await state(ld)
            row = {
                "case": label,
                "options": options,
                "error": err,
                "keys": sorted(result) if isinstance(result, dict) else str(type(result)),
                "state": current,
            }
            rows.append(row)
            print(f"  {label:<46} state={current!r} {err[:120]}")
            if current != "Unactivated":
                print("[!] STATE CHANGED — stopping matrix")
                break
        final = {
            "state": await state(ld),
            "brick": (await act.command(ld, "GetActivationStateRequest")).get("Value"),
        }
        out = ROOT / "lab" / "snapshots" / f"options-matrix-{act.datetime.datetime.now():%Y%m%d-%H%M%S}.json"
        out.write_text(json.dumps({"initial_state_rows": rows, "final": final}, indent=2), encoding="utf-8")
        print(f"[*] final state: {final['state']!r}; evidence: {out}")
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    return 0


if __name__ == "__main__":
    raise SystemExit(asyncio.run(main()))
