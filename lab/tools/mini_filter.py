"""Filter mini-archive JSONL for hactivation messages; print schema sample."""
from __future__ import annotations

import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

C.setup_console()

SRC = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\mini-1B.jsonl")
DST = C.LOGS / "mini-1B-hactivate.jsonl"
NEEDLES = [
    "should_hactivate",
    "hactivate",
    "Mobile Activation Startup",
    "BrickState",
    "Unbrick",
    "is_devfused",
    "has_baseband",
]


def main() -> int:
    kept: list[str] = []
    total = 0
    first: dict | None = None
    mad_lines: list[str] = []
    with SRC.open("r", encoding="utf-8", errors="replace") as f:
        for line in f:
            total += 1
            if first is None:
                try:
                    first = json.loads(line)
                except Exception:  # noqa: BLE001
                    first = {"_raw": line[:500]}
            if any(n in line for n in NEEDLES):
                kept.append(line)
            if "mobileactivationd" in line and len(mad_lines) < 40:
                mad_lines.append(line)
    print(f"[+] scanned {total} lines, kept {len(kept)}")
    print("=== schema (first line keys) ===")
    if first:
        print(json.dumps(first, indent=1)[:1500])
    print("=== mobileactivationd sample lines ===")
    for ln in mad_lines[:6]:
        print(ln[:600])
    DST.write_text("".join(kept), encoding="utf-8")
    print(f"[+] {len(kept)} matches -> {DST}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
