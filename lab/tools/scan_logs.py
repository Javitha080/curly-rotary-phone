"""Fast byte-pattern scan over lab\\logs (streaming, chunked, overlap-safe).

Usage:
  python lab\\tools\\scan_logs.py [pattern ...]
Defaults to the hactivation/unbrick markers.
"""
from __future__ import annotations

import pathlib
import sys

ROOT = pathlib.Path("lab/logs")
PATTERNS = [
    b"should_hactivate",
    b"Unbrick requested",
    b"Unbrick failed",
    b"is_internal_build",
    b"unbrickDevice",
    b"isDeviceBricked",
    b"Hactivation is enabled",
    b"use_hactivation",
]
CHUNK = 8 << 20
OVERLAP = 4096


def main(argv: list[str]) -> int:
    pats = [p.encode() for p in argv[1:]] or PATTERNS
    files = [p for p in ROOT.rglob("*") if p.is_file()
             and p.suffix.lower() in (".log", ".jsonl", ".txt")]
    files.sort(key=lambda p: -p.stat().st_size)
    print(f"scanning {len(files)} files, patterns={len(pats)}")
    hits = 0
    for f in files:
        size = f.stat().st_size
        found: dict[bytes, int] = {}
        tail = b""
        try:
            with f.open("rb") as fh:
                while True:
                    chunk = fh.read(CHUNK)
                    if not chunk:
                        break
                    data = tail + chunk
                    for pat in pats:
                        c = data.count(pat)
                        if c:
                            found[pat] = found.get(pat, 0) + c
                    tail = data[-OVERLAP:]
        except Exception as e:  # noqa: BLE001
            print(f"  ! {f.name}: {type(e).__name__}")
            continue
        if found:
            hits += sum(found.values())
            desc = ", ".join(f"{k.decode()}x{v}" for k, v in found.items())
            print(f"  HIT {f.name} ({size//1024//1024}MB): {desc}")
    print(f"total hits: {hits}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
