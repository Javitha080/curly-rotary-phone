"""Capture and inspect the Albert response to a stage-3 activation-info post.

Saves the raw body (buddyml or plist) and prints its first lines, top-level
structure, and any URLs it references. This is the server-side decision for
this device in its current state.

Evidence: lab/pulled/albert-body-<stamp>.bin + lab/snapshots/albert-body-<stamp>.json
"""
from __future__ import annotations

import asyncio
import json
import pathlib
import plistlib
import re
import sys

import requests

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

NOTES = C.ROOT / "ios-activation-protocol-notes-main" / "ios-activation-protocol-notes-main" / "scripts"
sys.path.insert(0, str(NOTES / "lib"))
import activation as act  # noqa: E402

URL_RE = re.compile(rb"https?://[^\s\"'<>]+")


async def amain() -> int:
    C.ensure_dirs()
    ld = await act.connect()
    snap: dict = {"started": C.now_iso()}
    try:
        session = await act.open_session(ld, post_activation=False)
        if session is None:
            print("session failed")
            return 1
        info = {k: v for k, v in session.info.items()}
        snap["stage3_keys"] = sorted(info)
        payload = plistlib.dumps(info)
        snap["posted_len"] = len(payload)
        resp = requests.post(
            act.ACT_URL,
            data={"activation-info": payload},
            headers={"Accept": "application/xml", "User-Agent": act.USER_AGENT,
                     "Expect": "100-continue"},
            timeout=40,
        )
        body = resp.content
        out = C.ROOT / "lab" / "pulled" / f"albert-body-{C.stamp()}.bin"
        out.write_bytes(body)
        snap.update({"status": resp.status_code, "len": len(body),
                     "ctype": resp.headers.get("Content-Type"),
                     "url": act.ACT_URL, "path": str(out)})
        try:
            parsed = plistlib.loads(body)
            snap["plist_keys"] = sorted(parsed) if isinstance(parsed, dict) else type(parsed).__name__
        except Exception:
            snap["plist_keys"] = None
        text = body[:6000].decode("utf-8", "replace")
        snap["head"] = text[:2500]
        snap["urls"] = sorted({m.group(0).decode("utf-8", "replace") for m in URL_RE.finditer(body)})[:20]
        print(f"status={resp.status_code} len={len(body)} ctype={snap['ctype']}")
        print("plist keys:", snap["plist_keys"])
        print("head:")
        print(text[:1800])
        print("urls:", snap["urls"])
    finally:
        await ld.close()
    path = C.SNAPSHOTS / f"albert-body-{C.stamp()}.json"
    path.write_text(json.dumps(snap, indent=2, default=str), encoding="utf-8")
    print(f"[*] evidence: {path}")
    return 0


if __name__ == "__main__":
    C.setup_console()
    raise SystemExit(asyncio.run(amain()))
