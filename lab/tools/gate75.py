"""gate75 -- disassemble the resolved _mbdz5ztWyQD target.

gate74: S-box constancy {164} -> slot 0x1003e7d28 -> auth fixup -> 0x1001ef8b8
(f5d9 diversifier matches blraa x8, x17 modifier).  This gate dumps the target
with string/stub annotations to identify the verify algorithm and the session
field it reads.

Evidence: lab/disasm/mbdz_target.asm + lab/logs/gate75-out.txt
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

GB = dict(fixups.got_binds())


def cstr(va: int, n: int = 120) -> str:
    try:
        o = m.vm_to_off(va)
        e = data.index(b"\x00", o)
        return data[o:e][:n].decode("utf-8", "replace")
    except Exception:  # noqa: BLE001
        return ""


def stub_name(tva: int) -> str | None:
    """dyld stub: adrp xN / add xN / ldr xN,[xN,#imm] -> GOT -> import name."""
    try:
        regs: dict[str, int] = {}
        for k in range(4):
            ins = next(iter(md.disasm(data[m.vm_to_off(tva + 4 * k):
                                            m.vm_to_off(tva + 4 * k) + 4],
                                      tva + 4 * k)), None)
            if ins is None:
                return None
            ops = [o.strip() for o in ins.op_str.split(",")]
            if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                    and ops[0] in regs and ops[1] in regs:
                regs[ops[0]] = regs[ops[1]] + int(ops[2][1:], 16)
            elif ins.mnemonic == "ldr" and "[" in ins.op_str:
                base = ins.op_str.split("[")[1].split(",")[0].strip()
                if base in regs and "#0x" in ins.op_str:
                    imm = int(ins.op_str.split("#")[1].split("]")[0], 16)
                    nm = GB.get(regs[base] + imm)
                    if nm:
                        return nm
        return None
    except Exception:  # noqa: BLE001
        return None


def qword(va: int) -> int | None:
    try:
        return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception:  # noqa: BLE001
        return None


# (1) resolve the slot + companion slots
SLOT = 0x1003E7D28
tgt = fixups.slot(SLOT)
L.append(f"[1] slot {hex(SLOT)} -> {tgt!r}")
if isinstance(tgt, tuple) and len(tgt) == 2 and tgt[0] == "auth":
    TARGET = tgt[1]
else:
    TARGET = None
for va in (0x1003E4360, 0x1003E42C8):
    r = fixups.slot(va)
    L.append(f"[1] companion {hex(va)} -> {r!r}")
    if isinstance(r, tuple) and len(r) == 2 and r[0] == "auth":
        s = cstr(r[1])
        if s:
            L.append(f"       cstr = '{s}'")

if TARGET is None:
    L.append("[!] no target resolved")
else:
    L.append(f"[2] target = {hex(TARGET)}")
    # find enclosing function head (pacibsp/paciasp backwards)
    head = TARGET
    for va in range(TARGET, TARGET - 0x2000, -4):
        w = struct.unpack_from("<I", data, m.vm_to_off(va))[0]
        if w in (0xD503233F, 0xD503237F):
            head = va
            break
    L.append(f"[2] enclosing head ~ {hex(head)} (from {hex(TARGET)})")

    rows: list[str] = []
    va = head
    end = TARGET + 0x600
    adrp: dict[str, int] = {}
    while va < end:
        ins = next(iter(md.disasm(data[m.vm_to_off(va):m.vm_to_off(va) + 4], va)), None)
        if ins is None:
            va += 4
            continue
        note = ""
        ops = [o.strip() for o in ins.op_str.split(",")]
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp:
            page = adrp[ops[0]] + int(ops[2][1:], 16)
            s = cstr(page)
            if s and all(32 <= ord(c) < 127 for c in s):
                note = f"  ; STR '{s}'"
            else:
                q = qword(page)
                if q is not None:
                    note = f"  ; qword {hex(q)}"
        elif ins.mnemonic == "bl":
            t = int(ins.op_str.lstrip("#"), 16)
            nm = stub_name(t)
            note = f"  ; -> {nm}" if nm else f"  ; -> {hex(t)}"
        elif ins.mnemonic in ("b", "b.eq", "b.ne", "b.gt", "b.lt", "b.hs", "b.lo",
                              "b.le", "b.ge", "cbz", "cbnz"):
            try:
                t = int(ins.op_str.split("#")[-1], 16)
                if head <= t < end:
                    note = f"  ; -> {hex(t)}"
            except Exception:  # noqa: BLE001
                pass
        rows.append(f"{hex(va)}: {ins.mnemonic:8s} {ins.op_str}{note}")
        va += 4

    asm_path = pathlib.Path(
        r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\mbdz_target.asm"
    )
    hdr = [f"# _mbdz5ztWyQD target  {hex(head)}..{hex(end)} (slot {hex(SLOT)} -> {hex(TARGET)})"]
    asm_path.write_text("\n".join(hdr + rows), encoding="utf-8", errors="replace")
    L.append(f"[3] wrote {len(rows)} insns -> {asm_path.name}")

    # BL target census
    bls: dict[str, int] = {}
    for r in rows:
        if ": bl " in r:
            key = r.split("; -> ")[-1] if "; -> " in r else "?"
            bls[key] = bls.get(key, 0) + 1
    L.append("[4] bl census:")
    for k, v in sorted(bls.items(), key=lambda kv: -kv[1]):
        L.append(f"    {v:3d}  {k}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate75-out.txt"
)
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:400])
