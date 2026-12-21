"""Locate the binary holding the 'W1' blocks (processSUInfo / handleSessionResponse,
0x1002e4698 / 0x100329a7c):
- walk pulled tree, byte-search for the selector strings
- for every MachO in the tree, test whether VA 0x100329a7c is mapped
- print sizes of usr/libexec/* > 2MB (candidates)
"""
from __future__ import annotations
import pathlib, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M

ROOT = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156")
TARGETS = [b"processSUInfo", b"handleSessionResponse", b"SUInfo",
           b"ActivationState", b"FactoryActivated"]
W1VA = 0x100329A7C
SUVA = 0x1002E4698

def is_macho(head: bytes) -> bool:
    return head[:4] in (b"\xcf\xfa\xed\xfe", b"\xce\xfa\xed\xfe")

print("=== string search ===")
for p in sorted(ROOT.rglob("*")):
    if not p.is_file():
        continue
    try:
        sz = p.stat().st_size
        if sz < 128:
            continue
        with open(p, "rb") as f:
            head = f.read(4)
            if not is_macho(head):
                continue
            data = f.read(min(sz, 80 << 20))
        hits = [t.decode() for t in TARGETS if t in data]
        # VA coverage
        cov = ""
        try:
            m = M.MachO(str(p))
            for va in (W1VA, SUVA):
                try:
                    off = m.vm_to_off(va)
                    if off is not None and 0 <= off < len(m.data):
                        cov += f" [maps {va:#x}]"
                except Exception:
                    pass
        except Exception as e:
            cov = f" <macho err {type(e).__name__}>"
        if hits or cov:
            print(f"  {p.relative_to(ROOT)}  ({sz} bytes)  hits={hits}{cov}")
    except Exception:
        pass

print("\n=== usr/libexec files > 2MB ===")
for p in sorted(ROOT.rglob("*")):
    if p.is_file():
        try:
            sz = p.stat().st_size
            if sz > 2_000_000 and "libexec" in str(p):
                print(f"  {sz:>10}  {p.relative_to(ROOT)}")
        except Exception:
            pass
