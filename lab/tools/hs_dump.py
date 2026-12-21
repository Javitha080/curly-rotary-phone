"""Dump the real drmHandshake response body: every key, type, length and the
raw bytes of `serverKP` / `HandshakeResponseMessage`.

Read-only: stage 1 + one HTTPS POST to Apple, no daemon mutation.
Evidence: lab/snapshots/hs-dump-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import sys

import requests

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402


def handshake(info: dict) -> tuple[int, bytes]:
    r = requests.post(
        act.DRM_URL,
        data=plistlib.dumps(info),
        headers={"Content-Type": "application/x-apple-plist",
                 "Accept": "application/xml",
                 "User-Agent": act.USER_AGENT,
                 "Expect": "100-continue"},
        timeout=30,
    )
    return r.status_code, r.content


async def amain() -> int:
    C.ensure_dirs()
    ld = await act.connect()
    out: dict = {}
    try:
        s1 = await act.command(ld, "CreateTunnel1SessionInfoRequest")
        si = s1.get("Value") if isinstance(s1, dict) else None
        if not isinstance(si, dict):
            print("stage1 refused:", act.innermost(s1))
            return 1
        print("stage1 keys:")
        for k, v in si.items():
            n = len(v) if isinstance(v, (bytes, bytearray)) else None
            print(f"   {k:<32} {type(v).__name__:<8} {n}")
        out["stage1"] = {k: (type(v).__name__,
                             len(v) if isinstance(v, (bytes, bytearray)) else str(v)[:200])
                         for k, v in si.items()}
        hrm = si.get("HandshakeRequestMessage", b"")
        out["hrm_hex"] = hrm.hex()
        print("HRM:", hrm.hex())

        code, body = await asyncio.to_thread(handshake, si)
        print(f"\ndrmHandshake HTTP {code}, {len(body)} B")
        out["http"] = code
        if code != 200 or not body:
            return 1
        # try plist, else raw
        try:
            d = plistlib.loads(body)
        except Exception as exc:  # noqa: BLE001
            print("not a plist:", exc, body[:200])
            out["raw_head"] = body[:400].hex()
            return 0
        print("response keys:")
        for k, v in d.items():
            if isinstance(v, (bytes, bytearray)):
                print(f"   {k:<32} data   {len(v):>5}  {bytes(v)[:48].hex()}")
                out[k] = {"len": len(v), "head": bytes(v)[:256].hex()}
            elif isinstance(v, dict):
                print(f"   {k:<32} dict   keys={sorted(v)[:12]}")
                out[k] = {"type": "dict", "keys": sorted(v)}
            else:
                print(f"   {k:<32} {type(v).__name__}  {str(v)[:80]}")
                out[k] = {"type": type(v).__name__, "val": str(v)[:300]}
        out["dumps"] = plistlib.dumps(d).hex()[:4000]
    finally:
        try:
            await ld.close()
        except Exception:  # noqa: BLE001
            pass
        p = C.SNAPSHOTS / f"hs-dump-{C.stamp()}.json"
        p.write_text(json.dumps(out, indent=2), encoding="utf-8")
        print("saved", p)
    return 0


if __name__ == "__main__":
    sys.exit(asyncio.run(amain()))
