"""Wait for the first captive-portal event from the phone, then exit.

Tails lab/logs/portal-<stamp>.jsonl and exits 0 the moment a dns or http
event arrives from a source that is NOT this PC (127.0.0.1 / 192.168.8.166),
printing the event line. Exits 1 on timeout. Run in the background to get an
automatic notification when the phone starts querying the rig.

    python lab/tools/portal_wait.py --stamp live1 --timeout 900
"""
from __future__ import annotations

import argparse
import json
import pathlib
import sys
import time

ME = {"127.0.0.1", "192.168.8.166", "::1", "0.0.0.0"}


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--stamp", required=True)
    ap.add_argument("--timeout", type=int, default=900,
                    metavar="SECONDS")
    args = ap.parse_args()

    path = (pathlib.Path(__file__).resolve().parents[2]
            / "lab" / "logs" / f"portal-{args.stamp}.jsonl")
    deadline = time.monotonic() + args.timeout
    seen = 0
    while time.monotonic() < deadline:
        if not path.exists():
            time.sleep(0.5)
            continue
        try:
            lines = path.read_text(encoding="utf-8",
                                   errors="replace").splitlines()
        except OSError:
            time.sleep(0.5)
            continue
        for line in lines[seen:]:
            seen += 1
            try:
                ev = json.loads(line)
            except Exception:
                continue
            # portal_rig schema: {"ev": "dns"|"http"}; portal/tools §8 schema:
            # {"method": ..., "path": ...} — accept either
            hit = (ev.get("ev") in ("dns", "http")
                   or (ev.get("path") and ev.get("method")))
            if hit and ev.get("src") not in ME:
                print(f"PHONE EVENT: {line}", flush=True)
                return 0
        time.sleep(0.5)
    print(f"timeout after {args.timeout}s: no external query "
          f"(file={path})", file=sys.stderr, flush=True)
    return 1


if __name__ == "__main__":
    sys.exit(main())
