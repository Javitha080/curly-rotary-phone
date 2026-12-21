"""Classify tracev3 storage in the ostrace archive: are runtime messages stored
COMPOSED (NSLog-style, value inlined) or as format+args? Uses known live lines
from previous syslog captures as controls, plus the should_hactivate dump."""
from __future__ import annotations

import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

C.setup_console()

NEEDLES = [
    b"should_hactivate: ",          # composed dump if maLog composes first
    b"Buddy pid:",                  # backboardd live line, composed value 238
    b"Check Activation! State",     # Setup live line
    b"Buddy running:",              # backboardd
    b"Unbrick requested by ",       # mad XPC log, %@ composed
    b"Reactivation requested by ",
    b"Got activation state notification",
    b"Device is hactivated",
    b"setup complete:",
]
PRINTABLE_MIN = 4


def main() -> int:
    archives = sorted(C.LOGS.glob("ostrace-*.logarchive"))
    root = archives[-1]
    print(f"[*] scanning {root.name}")
    files = [p for p in root.rglob("*") if p.is_file()]
    print(f"[*] {len(files)} files")
    for needle in NEEDLES:
        total = 0
        samples: list[str] = []
        for path in files:
            data = path.read_bytes()
            start = 0
            while True:
                idx = data.find(needle, start)
                if idx < 0:
                    break
                total += 1
                if len(samples) < 3:
                    lo = max(0, idx - 120)
                    hi = min(len(data), idx + len(needle) + 200)
                    runs = []
                    cur = bytearray()
                    for b in data[lo:hi]:
                        if 0x20 <= b <= 0x7E:
                            cur.append(b)
                        else:
                            if len(cur) >= PRINTABLE_MIN:
                                runs.append(cur.decode("ascii"))
                            cur.clear()
                    if len(cur) >= PRINTABLE_MIN:
                        runs.append(cur.decode("ascii"))
                    samples.append(
                        f"{path.relative_to(root)}@0x{idx:x}: " + " | ".join(runs)[:400]
                    )
                start = idx + len(needle)
        print(f"\n=== {needle!r}: {total} hit(s)")
        for s in samples:
            print("   " + s)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
