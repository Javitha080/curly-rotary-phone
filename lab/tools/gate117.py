"""gate117 -- callers of validateActivationDataSignature (0x100329f34)
and the exact x2/x3 (data/sig) sources; plus _getSessionActivationRecordFromData
callers; plus read CTParseKey body from gate116 file.

Evidence: lab/logs/gate117-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import fixups  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []
fixups_got = dict(fixups.got_binds())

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
    for d, n in syms:
        if d <= va and n:
            best = (n, d)
        elif d > va:
            break
    if best[0]:
        return f"{best[0]}+{hex(va - best[1])}" if va != best[1] else best[0]
    return "?"


TARGETS = {0x100329F34: "validateActivationDataSignature",
           0x1003213FC: "_getSessionActivationRecordFromData",
           0x10032F218: "handleActivationInfoWithSession"}


def find_bls(target: int) -> list[int]:
    out = []
    for seg in m.segments:
        name = seg.get("segname") or seg.get("name") or ""
        if name != "__TEXT_EXEC" and name != "__TEXT":
            continue
        va0 = seg.get("vmaddr")
        sz = seg.get("vmsize") or 0
        cur = va0
        while cur < va0 + sz:
            o = m.vm_to_off(cur)
            if o is None:
                cur += 4
                continue
            chunk = data[o:o + min(0x8000, va0 + sz - cur)]
            for ins in md.disasm(chunk, cur):
                if ins.mnemonic == "bl":
                    try:
                        t = int(ins.op_str.lstrip("#"), 16)
                    except ValueError:
                        continue
                    if t == target:
                        out.append(ins.address)
            cur += 0x8000
    return out


L.append("[callers]")
for t, nm in TARGETS.items():
    cs = find_bls(t)
    L.append(f"  {nm} ({hex(t)}): {len(cs)} bl callers")
    for c in cs:
        L.append(f"      {hex(c)}  in {name_at(c)}")

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate117-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print(f"SAVED -> {outp}")
