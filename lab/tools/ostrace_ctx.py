"""Wide-context dump around should_hactivate / DeviceType decision-tree hits
in the collected ostrace archive, to spot stored argument strings (YES/NO/0/1)
adjacent to the format strings in tracev3 string storage."""
from __future__ import annotations

import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import _common as C  # noqa: E402

C.setup_console()

NEEDLES = [
    b"should_hactivate",
    b"no hactivation override detected",
    b"we are overriding hactivation",
    b"This is some kinda dev board",
    b"Mobile Activation Startup",
]
WINDOW = 4096
OUT = C.LOGS / "ostrace-wide-ctx.txt"


def main() -> int:
    archives = sorted(C.LOGS.glob("ostrace-*.logarchive"))
    if not archives:
        print("[!] no archive")
        return 1
    root = archives[-1]
    print(f"[*] scanning {root.name}")
    out: list[str] = []
    files = [p for p in root.rglob("*") if p.is_file()]
    for path in files:
        data = path.read_bytes()
        rel = path.relative_to(root)
        for needle in NEEDLES:
            start = 0
            while True:
                idx = data.find(needle, start)
                if idx < 0:
                    break
                lo = max(0, idx - WINDOW)
                hi = min(len(data), idx + len(needle) + WINDOW)
                chunk = data[lo:hi]
                # keep every printable run >= 2 chars so short args (0/1/YES) show
                runs: list[str] = []
                cur = bytearray()
                for b in chunk:
                    if 0x20 <= b <= 0x7E:
                        cur.append(b)
                    else:
                        if len(cur) >= 2:
                            runs.append(cur.decode("ascii"))
                        cur.clear()
                if len(cur) >= 2:
                    runs.append(cur.decode("ascii"))
                out.append(f"=== {rel} off=0x{idx:x} needle={needle!r} ===")
                out.append(" | ".join(runs))
                out.append("")
                start = idx + len(needle)
    OUT.write_text("\n".join(out), encoding="utf-8")
    print(f"[+] {len(out)//3} contexts -> {OUT}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
