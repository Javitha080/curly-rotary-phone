"""gate119d -- raw-search for bl encodings to the two objc stubs."""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
m = M.MachO(str(BIN))
d = m.data

syms = []
p = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm"
    r"\syms-mad-24B156.txt")
for line in p.read_text(encoding="utf-8", errors="replace").splitlines():
    if "  " in line:
        a, n = line.split("  ", 1)
        try:
            syms.append((int(a, 16), n))
        except ValueError:
            pass
syms.sort()


def name_at(va: int) -> str:
    best = ("", 0)
    for dd, n in syms:
        if dd <= va and n:
            best = (n, dd)
        elif dd > va:
            break
    if best[0]:
        return f"{best[0]}+{hex(va - best[1])}" if va != best[1] else best[0]
    return "?"


def find_bl_to(target: int) -> list[int]:
    hits = []
    for seg in m.segments:
        nm = seg.get("name") or ""
        if nm not in ("__TEXT_EXEC", "__TEXT"):
            continue
        va0 = seg["vmaddr"]
        fo = seg["fileoff"]
        fsz = seg["filesize"]
        # scan every 4-byte aligned offset in file
        for off in range(0, fsz - 3, 4):
            w = struct.unpack_from("<I", d, fo + off)[0]
            if (w & 0xFC000000) != 0x94000000:  # BL
                continue
            imm26 = w & 0x03FFFFFF
            if imm26 & 0x02000000:
                imm26 -= 0x04000000
            pc = va0 + off
            if pc + imm26 * 4 == target:
                hits.append(pc)
    return hits


for t, nm in ((0x1003508E0, "msgSend$handleActivationInfoWithSession"),
              (0x100352680, "msgSend$validateActivationDataSignature")):
    hs = find_bl_to(t)
    print(f"bl -> {hex(t)} ({nm}): {len(hs)}")
    for h in hs:
        print(f"    {hex(h)}  {name_at(h)}")
