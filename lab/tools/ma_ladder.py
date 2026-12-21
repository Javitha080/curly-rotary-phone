"""Re-run the activation ladder now that the device is online, and diff it.

Records, in one snapshot:
  * lockdown activation values (state, ticket version, SKey, postponement)
  * CreateTunnel1SessionInfoRequest key set / sizes
  * drmHandshake result
  * CreateTunnel1ActivationInfoRequest: randomness present, baseband flags
  * HandleActivationInfoRequest and ...WithSessionRequest with a self-signed
    RSA record built from the live randomness
  * final state

Usage: python lab/tools/ma_ladder.py [--tag online]
Evidence: lab/snapshots/ma-ladder-<stamp>.json
"""
from __future__ import annotations

import argparse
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

LOCKDOWN_KEYS = (
    "ActivationState", "BrickState", "BasebandActivationTicketVersion",
    "SKeyStatus", "SKeyHash", "ActivationRandomness",
    "kCTPostponementStatus", "kCTPostponementInfoServiceProvisioningState",
)


async def values(ld) -> dict:
    out: dict = {}
    for key in LOCKDOWN_KEYS:
        try:
            out[key] = await asyncio.wait_for(ld.get_value(key=key), timeout=8)
        except Exception as exc:  # noqa: BLE001
            out[key] = f"<{type(exc).__name__}: {exc}>"
    return out


def shape(value) -> dict:
    out = {}
    for k, v in value.items():
        if isinstance(v, (bytes, bytearray)):
            out[k] = f"bytes[{len(v)}]"
        elif isinstance(v, dict):
            out[k] = f"dict[{len(v)}]"
        elif isinstance(v, list):
            out[k] = f"list[{len(v)}]"
        else:
            out[k] = v
    return out


async def amain(tag: str) -> int:
    C.ensure_dirs()
    ld = await act.connect()
    report: dict = {"tag": tag, "started": C.now_iso(), "device": ld.udid[-4:]}
    try:
        report["before"] = await values(ld)

        t0 = time.monotonic()
        session = await act.open_session(ld, post_activation=False)
        report["session_ms"] = int((time.monotonic() - t0) * 1000)
        if session is None:
            report["error"] = "session flow failed"
            return 1
        report["stage1_value_shape"] = shape(session.value)
        report["handshake"] = f"bytes[{len(session.handshake)}]"
        report["stage3_keys"] = sorted(session.info)
        report["stage3_shape"] = shape(session.info)
        inner = session.inner
        bb = inner.get("BasebandRequestInfo", {})
        report["baseband"] = shape(bb)
        report["randomness"] = act.randomness_of(session)
        report["activation_state_in_xml"] = inner.get("ActivationRequestInfo", {}).get("ActivationState")

        for command in ("HandleActivationInfoRequest", "HandleActivationInfoWithSessionRequest"):
            record = act.build_record(ld.udid, (await ld.get_value(key="SerialNumber")) or "",
                                      report["randomness"])
            t1 = time.monotonic()
            result = await act.send(ld, {"Command": command, "Value": record})
            report[command] = {
                "ms": int((time.monotonic() - t1) * 1000),
                "innermost": act.innermost(result),
                "randomness_match": act.parse_randomness(result),
                "raw_len": len(str(result.get("Error", ""))),
                "raw": str(result.get("Error", ""))[:6000],
            }
            # one submission per session: rebuild the session for the second command
            if command == "HandleActivationInfoRequest":
                session = await act.open_session(ld, post_activation=False)
                if session is None:
                    break
                report["randomness"] = act.randomness_of(session)

        report["after"] = await values(ld)
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    out = C.SNAPSHOTS / f"ma-ladder-{C.stamp()}.json"
    out.write_text(json.dumps(report, indent=2, default=str), encoding="utf-8")
    print(json.dumps(report, indent=2, default=str)[:6000])
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--tag", default="online")
    args = ap.parse_args()
    C.setup_console()
    raise SystemExit(asyncio.run(amain(args.tag)))
