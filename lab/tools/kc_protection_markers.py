"""Check both local kernelcaches for memory-protection layer markers:
SPTM (new secure page table monitor) vs PPL/KTRR (classic page protection).
Answers whether the A14 (t8101) build even carries SPTM code/strings.

Read-only, local files only. Evidence: lab/logs/kc_protection_markers.txt
"""
from __future__ import annotations

import pathlib

TARGETS = [
    ("24B156 (vulnerable)", r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin"),
    ("24C69  (fixed)", r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho"),
]
MARKERS = [
    b"SPTM", b"sptm", b"SecurePageTable", b"PageTableMonitor",
    b"PPL", b"ppl_task", b"ppl_", b"KTRR", b"ktrr",
    b"BootSessionUUID", b"cpacr",
]
OUT = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\kc_protection_markers.txt")

def main() -> int:
    out: list[str] = []
    for label, path in TARGETS:
        p = pathlib.Path(path)
        if not p.exists():
            out.append(f"{label}: MISSING {path}")
            continue
        data = p.read_bytes()
        out.append(f"{label}: {len(data)} bytes")
        for m in MARKERS:
            count = data.count(m)
            # first occurrence context
            idx = data.find(m)
            ctx = ""
            if idx >= 0:
                raw = data[max(0, idx - 24): idx + len(m) + 32]
                ctx = "".join(chr(b) if 32 <= b < 127 else "." for b in raw)
            out.append(f"  {m.decode()!r}: count={count} first_ctx={ctx!r}")
    text = "\n".join(out) + "\n"
    OUT.write_text(text, encoding="utf-8")
    print(text)
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
