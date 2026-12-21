"""gate79 -- who writes the session object?  (a) find the 0xf8af pacia site
(entry braa target = per-session fn ptr), (b) find the DRM session generator
via its log string and dump the fields it stores into session/ctx.

Evidence: lab/disasm/session_writer.asm + lab/logs/gate79-out.txt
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

TEXT = next(s for s in m.segments
            if (s.get("segname") or s.get("name")) == "__TEXT")
TSTART, TEND = TEXT["vmaddr"], TEXT["vmaddr"] + TEXT["filesize"]


def cstr(va: int, n: int = 140) -> str:
    try:
        o = m.vm_to_off(va)
        e = data.index(b"\x00", o)
        s = data[o:e][:n].decode("utf-8", "replace")
        return s if all(32 <= ord(c) < 127 for c in s) else ""
    except Exception:  # noqa: BLE001
        return ""


def stub_name(tva: int) -> str | None:
    try:
        regs: dict[str, int] = {}
        for k in range(4):
            va = tva + 4 * k
            o = m.vm_to_off(va)
            if o is None:
                return None
            ins = next(iter(md.disasm(data[o:o + 4], va)), None)
            if ins is None:
                return None
            ops = [x.strip() for x in ins.op_str.split(",")]
            if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
                regs[ops[0]] = int(ops[1][1:], 16)
            elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                    and ops[0] in regs and ops[1] in regs:
                regs[ops[0]] = regs[ops[1]] + int(ops[2][1:], 16)
            elif ins.mnemonic == "ldr" and "[" in ins.op_str:
                base = ins.op_str.split("[")[1].split(",")[0].strip()
                if base in regs and "#0x" in ins.op_str:
                    imm = int(ins.op_str.split("#")[1].split("]")[0], 16)
                    nm = fixups_got.get(regs[base] + imm)
                    if nm:
                        return nm
        return None
    except Exception:  # noqa: BLE001
        return None


def enclosing_fn(va: int) -> int:
    for a in range(va, max(TSTART, va - 0x8000), -4):
        o = m.vm_to_off(a)
        if o is None:
            break
        w = struct.unpack_from("<I", data, o)[0]
        if w in (0xD503233F, 0xD503237F):
            return a
    return va


def disasm_window(start: int, n: int, tag: str) -> list[str]:
    rows = [f"## {tag} @ {hex(start)}"]
    adrp: dict[str, int] = {}
    va = start
    for _ in range(n):
        o = m.vm_to_off(va)
        if o is None or o + 4 > len(data):
            break
        ins = next(iter(md.disasm(data[o:o + 4], va)), None)
        if ins is None:
            va += 4
            continue
        note = ""
        ops = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp:
            page = adrp[ops[0]] + int(ops[2][1:], 16)
            s = cstr(page)
            note = f"  ; STR '{s}'" if s else f"  ; ptr {hex(page)}"
        elif ins.mnemonic == "bl":
            tt = int(ins.op_str.lstrip("#"), 16)
            nm = stub_name(tt)
            note = f"  ; -> {nm}" if nm else f"  ; -> {hex(tt)}"
        elif ins.mnemonic in ("b", "b.eq", "b.ne", "b.gt", "b.lt", "b.hs", "b.lo",
                              "b.le", "b.ge", "cbz", "cbnz"):
            try:
                note = f"  ; -> {int(ins.op_str.split('#')[-1], 16):#x}"
            except Exception:  # noqa: BLE001
                pass
        rows.append(f"{hex(va)}: {ins.mnemonic:8s} {ins.op_str}{note}")
        va += 4
    return rows


# ---- (a) scan __TEXT for MOVZ with the diversifier immediates ----
DIVS = {0xF8AF, 0xCD9B, 0x8C0C, 0x0D16, 0x094F}
asm: list[str] = ["# diversifier signers + session writer"]
found_movz: list[tuple[int, int]] = []   # (va, imm)
va = TSTART
end = min(TEND, TSTART + 0x400000)
while va < end:
    o = m.vm_to_off(va)
    if o is None:
        va += 4
        continue
    w = struct.unpack_from("<I", data, o)[0]
    # MOVZ Xd, #imm16  (sf=1, opc=10, hw=00): 1 10 100101 hw imm16 Rd
    if (w & 0xFF800000) == 0xD2800000 and ((w >> 5) & 0xFFFF) in DIVS:
        found_movz.append((va, (w >> 5) & 0xFFFF))
    va += 4
L.append(f"[1] MOVZ diversifiers found: {len(found_movz)}")
for va, imm in found_movz:
    L.append(f"      {hex(va)}  # {hex(imm)}")

for va, imm in found_movz:
    # look back 2 and ahead 10 for pacia/pacib/autia/paciza
    ctx_rows: list[str] = []
    for a in range(va - 8, va + 40, 4):
        o = m.vm_to_off(a)
        if o is None:
            continue
        w = struct.unpack_from("<I", data, o)[0]
        ins = next(iter(md.disasm(data[o:o + 4], a)), None)
        if ins is None:
            continue
        mark = ""
        if ins.mnemonic in ("pacia", "pacib", "pacda", "pacdb", "paciza", "pacibz",
                            "pacdza", "autia", "autib", "blraa", "blrab",
                            "braa", "brab", "retaa", "retab"):
            mark = "   <<< PAC"
        ctx_rows.append(f"    {hex(a)}: {ins.mnemonic:8s} {ins.op_str}{mark}")
    L.append(f"[2] signer ctx for {hex(va)} (# {hex(imm)}):")
    L += ctx_rows

# ---- (b) DRM session generator via log string ----
for needle in ("Generated new DRM session", "Forcibly refreshing DRM session",
               "Failed to process handshake response message"):
    hits = fixups.find_cfstrings(needle)
    L.append(f"[3] cfstring '{needle}': {[(hex(a), s) for a, s in hits]}")
    for cfa, _s in hits:
        # find code refs: adrp+add producing the chars ptr (base-16) or struct base
        target_bases = {cfa, cfa - 16}
        refs: list[int] = []
        va = TSTART
        while va < end:
            o = m.vm_to_off(va)
            if o is None:
                va += 4
                continue
            w = struct.unpack_from("<I", data, o)[0]
            # ADRP Xd, #imm
            if (w & 0x9F000000) == 0x90000000:
                immlo = (w >> 29) & 3
                immhi = (w >> 5) & 0x7FFFF
                imm = (immhi << 2) | immlo
                if imm & (1 << 20):
                    imm -= 1 << 21
                page = (va & ~0xFFF) + (imm << 12)
                rd = w & 0x1F
                # look ahead 3 insns for ADD Xd, Xn, #imm12 -> page+imm
                for k in range(1, 5):
                    o2 = m.vm_to_off(va + 4 * k)
                    if o2 is None:
                        break
                    w2 = struct.unpack_from("<I", data, o2)[0]
                    if (w2 & 0xFFC00000) == 0x91000000 and (w2 & 0x1F) == rd \
                            and ((w2 >> 5) & 0x1F) == rd:
                        addend = (w2 >> 10) & 0xFFF
                        if (w2 >> 22) & 1:   # shift12
                            addend <<= 12
                        if page + addend in target_bases:
                            refs.append(va)
                        break
            va += 4
        L.append(f"      code refs to '{needle}': {[hex(r) for r in refs]}")
        for r in refs:
            fn = enclosing_fn(r)
            L.append(f"        ref {hex(r)} in fn {hex(fn)}")
            asm += disasm_window(fn, 400, f"session-gen fn for '{needle}' head {hex(fn)}")
            break   # dump first ref's fn only

out_asm = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm\session_writer.asm")
out_asm.write_text("\n".join(asm), encoding="utf-8", errors="replace")
L.append(f"[4] wrote {len(asm)} lines -> {out_asm.name}")

out = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate79-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L), "lines")
for ln in L:
    print(ln[:400])
