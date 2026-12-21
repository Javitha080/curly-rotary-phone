"""Probe the tunnel1 session/activation-info flow for local trust.

1. CreateTunnel1SessionInfoRequest -> dump the Value schema (keys, types, sizes).
2. CreateTunnel1ActivationInfoRequest with fabricated handshake responses
   (junk, empty plist, echoed session info, fake message/serverKP fields) and
   record the deepest error for each.

Evidence: lab/snapshots/ma-tunnel-<stamp>.json
"""
from __future__ import annotations

import asyncio
import base64
import json
import pathlib
import plistlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402


def describe(obj, depth=0, prefix=""):
    """Return a structural description: key -> type/len, recursing into dicts."""
    pad = "  " * depth
    if isinstance(obj, dict):
        out = []
        for k, v in obj.items():
            if isinstance(v, dict):
                out.append(f"{pad}{k}: dict({len(v)})")
                out.extend(describe(v, depth + 1))
            elif isinstance(v, (bytes, bytearray)):
                head = bytes(v[:16])
                out.append(f"{pad}{k}: bytes[{len(v)}] {head!r}")
            elif isinstance(v, str):
                out.append(f"{pad}{k}: str[{len(v)}] {v[:64]!r}")
            elif isinstance(v, list):
                out.append(f"{pad}{k}: list[{len(v)}] first={type(v[0]).__name__ if v else None}")
            else:
                out.append(f"{pad}{k}: {type(v).__name__} {v!r}")
        return out
    return [f"{pad}{type(obj).__name__}"]


async def amain() -> int:
    C.ensure_dirs()
    ld = await act.connect()
    snap: dict = {"started": C.now_iso(), "session_info": None, "cases": []}
    try:
        resp = await act.send(ld, {"Command": "CreateTunnel1SessionInfoRequest"})
        value = resp.get("Value")
        snap["session_info"] = {"ok": isinstance(value, dict),
                                "shape": describe(value) if isinstance(value, dict) else None,
                                "innermost": act.innermost(resp)}
        print("== CreateTunnel1SessionInfoRequest ==")
        print(f"  ok={isinstance(value, dict)} innermost={act.innermost(resp)[:100]}")
        if isinstance(value, dict):
            for line in describe(value):
                print("  " + line)
            (C.SNAPSHOTS / f"ma-tunnel-sessioninfo-{C.stamp()}.json").write_text(
                json.dumps(value, indent=2, default=lambda b: base64.b64encode(b).decode()), encoding="utf-8")

        junk_plist = plistlib.dumps({})
        cases = [
            ("junk-bytes", b"junk"),
            ("empty-plist", junk_plist),
            ("session-info-echo", value if isinstance(value, dict) else {}),
            ("hrs-junk", {"HandshakeResponseMessage": b"junk"}),
            ("hrs-empty", {"HandshakeResponseMessage": b""}),
            ("hrs-junk-serverKP", {"HandshakeResponseMessage": b"junk", "serverKP": b"junk"}),
            ("hrs-junk-sig", {"HandshakeResponseMessage": b"junk", "signature": b"junk"}),
            ("collection-empty", {"CollectionBlob": b""}),
        ]
        for label, val in cases:
            r = await act.send(ld, {"Command": "CreateTunnel1ActivationInfoRequest", "Value": val})
            row = {"label": label, "innermost": act.innermost(r),
                   "value_keys": list(r["Value"].keys()) if isinstance(r.get("Value"), dict) else None,
                   "raw": str(r.get("Error", ""))[:1200]}
            snap["cases"].append(row)
            print(f"  {label:<24} {row['innermost'][:110]}")
        snap["state_after"] = {k: await ld.get_value(key=k) for k in ("ActivationState", "BrickState")}
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
    out = C.SNAPSHOTS / f"ma-tunnel-{C.stamp()}.json"
    out.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {out}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
