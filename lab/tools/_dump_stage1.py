"""Dump the full stage-1 CreateTunnel1SessionInfoRequest response from the newest
session-probe snapshot (CollectionBlob / HandshakeRequestMessage contents)."""
from __future__ import annotations

import glob
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]


def main() -> int:
    fs = sorted(glob.glob(str(ROOT / "lab" / "snapshots" / "session-probe-*.json")))
    if not fs:
        print("no session-probe snapshot")
        return 1
    d = json.loads(pathlib.Path(fs[-1]).read_text(encoding="utf-8"))
    for step in d.get("steps", []):
        if step.get("label") != "stage1-session-info":
            continue
        val = step.get("resp", {}).get("Value", {})
        for k, v in val.items():
            print("=" * 70)
            print("KEY:", k)
            if isinstance(v, (bytes, bytearray)):
                print("len:", len(v))
                print(v[:4000].decode("utf-8", "replace"))
            else:
                print(str(v)[:4000])
    return 0


if __name__ == "__main__":
    sys.exit(main())
