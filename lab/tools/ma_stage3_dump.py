"""Dump the device-produced activation-info structures (DeviceInfo, BasebandRequestInfo).

Opens one tunnel-1 session (post_activation=False to avoid Albert traffic) and
saves every field of the device-side structures with bytes summarized.

Evidence: lab/snapshots/ma-stage3-dump-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402


def describe(value):
    if isinstance(value, (bytes, bytearray)):
        head = bytes(value[:32])
        return {"type": "bytes", "len": len(value), "head_hex": head.hex()}
    if isinstance(value, dict):
        return {k: describe(v) for k, v in value.items()}
    if isinstance(value, list):
        return [describe(v) for v in value]
    return value


async def amain() -> int:
    C.ensure_dirs()
    ld = await act.connect()
    try:
        session = await act.open_session(ld, post_activation=False)
        if session is None:
            print("session failed")
            return 1
        inner = session.inner
        out = {
            "started": C.now_iso(),
            "top_keys": sorted(inner),
            "DeviceID": describe(inner.get("DeviceID")),
            "DeviceInfo": describe(inner.get("DeviceInfo")),
            "BasebandRequestInfo": describe(inner.get("BasebandRequestInfo")),
            "ActivationRequestInfo": describe(inner.get("ActivationRequestInfo")),
            "DeviceCertRequest": describe(inner.get("DeviceCertRequest")),
            "SoftwareUpdateRequestInfo": describe(inner.get("SoftwareUpdateRequestInfo")),
        }
    finally:
        await ld.close()
    path = C.SNAPSHOTS / f"ma-stage3-dump-{C.stamp()}.json"
    path.write_text(json.dumps(out, indent=2, default=str), encoding="utf-8")
    print(json.dumps(out, indent=2, default=str)[:7000])
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
