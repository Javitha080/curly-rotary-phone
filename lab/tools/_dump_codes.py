"""Print the exact MobileActivation error codes from the latest ws-* snapshots,
plus the full structure of the newest session-probe snapshot (stage-1 HRM bytes)."""
from __future__ import annotations

import glob
import json
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parents[2]


def codes(raw: str) -> list[tuple[str, str]]:
    return re.findall(r'Code=(-?\d+) "([^"]{0,90})', raw)


def main() -> int:
    ws = sorted(glob.glob(str(ROOT / "lab" / "snapshots" / "ws-*.json")))
    if ws:
        d = json.loads(pathlib.Path(ws[-1]).read_text(encoding="utf-8"))
        print("== latest ws snapshot:", pathlib.Path(ws[-1]).name)
        for c in d.get("cases", []):
            print(f"  {str(c.get('label'))[:52]:<52} {codes(c.get('raw', ''))}")

    sp = sorted(glob.glob(str(ROOT / "lab" / "snapshots" / "session-probe-*.json")))
    if sp:
        d = json.loads(pathlib.Path(sp[-1]).read_text(encoding="utf-8"))
        print("\n== latest session-probe:", pathlib.Path(sp[-1]).name)

        def walk(o, pre=""):
            if isinstance(o, dict):
                for k, v in o.items():
                    walk(v, pre + "/" + str(k))
            elif isinstance(o, list):
                print(pre, f"[list len={len(o)}]")
                for i, v in enumerate(o[:8]):
                    walk(v, f"{pre}[{i}]")
            else:
                s = str(o)
                print(pre, "=", s[:200])

        walk(d)
    return 0


if __name__ == "__main__":
    sys.exit(main())
