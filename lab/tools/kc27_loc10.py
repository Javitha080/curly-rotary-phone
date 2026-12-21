"""kc27_loc10:
(1) find the packed pointer 0xfffffff007436a74 (rv assert string VA) in
    __DATA_CONST/__DATA of 24C69 -> if found, xref the record from code
    (adrp+add+ldr) to locate the assert call site;
(2) rescan callers of the 24B156 AFKEP thunks using CONDITIONAL branches
    (assert-fail is b.<cond> -> thunk) and dump the real function.

Evidence: lab/logs/kc27_loc10.txt
"""
import mmap
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")
OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")

RV_VA = 0xFFFFFFF007436A74
THUNKS_24B156 = [
    ("oobHdr.rspSize", 0xFFFFFFF0088F0820),
    ("rspAddress", 0xFFFFFFF0088F07B8),
    ("sizeCheck", 0xFFFFFFF0088F070C),  # observed thunk starts nearby
]


def segments(mm):
    ncmds = struct.unpack_from("<I", mm, 16)[0]
    off = 32
    segs = []
    for _ in range(ncmds):
        cmd, cmdsz = struct.unpack_from("<II", mm, off)
        if cmd == 0x19:
            name = mm[off + 8:off + 24].split(b"\0")[0].decode()
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", mm, off + 24)
            segs.append((name, vmaddr, vmsize, fileoff, filesize))
        off += cmdsz
    return segs


def va2off(segs, va):
    for name, vmaddr, vmsize, fileoff, filesize in segs:
        if vmaddr <= va < vmaddr + filesize:
            return fileoff + (va - vmaddr)
    return None


def off2va(segs, off):
    for name, vmaddr, vmsize, fileoff, filesize in segs:
        if fileoff <= off < fileoff + filesize:
            return vmaddr + (off - fileoff)
    return None


def cstr(mm, off, n=100):
    end = mm.find(b"\0", off, off + n)
    return bytes(mm[off:end if end >= 0 else off + n]).decode("latin1")


def adrp_target(w, pc):
    if w & 0x9F000000 != 0x90000000:
        return None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x1FFFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= 1 << 21
    return (pc & ~0xFFF) + (imm << 12)


def dump_window(mm, segs, center_off, before, after, md, title):
    start = max(center_off - before, 0)
    end = center_off + after
    start_va = off2va(segs, start)
    print(f"\n== {title} ==")
    pend = {}
    for insn in md.disasm(bytes(mm[start:end]), start_va):
        extra = ""
        if insn.size == 4:
            if insn.mnemonic == "adrp":
                for op in insn.operands:
                    if op.type == CS_OP_IMM:
                        pend[insn.reg_name(insn.operands[0].reg)] = op.imm
            elif insn.mnemonic in ("add", "ldr") and len(insn.operands) >= 2:
                if insn.mnemonic == "add" and len(insn.operands) >= 3:
                    dst = insn.reg_name(insn.operands[0].reg)
                    src = insn.reg_name(insn.operands[1].reg)
                    if src in pend and insn.operands[2].type == CS_OP_IMM:
                        va = pend[src] + insn.operands[2].imm
                        o = va2off(segs, va)
                        if o is not None:
                            s = cstr(mm, o, 80)
                            if s.isprintable() and len(s) >= 4:
                                extra = f'  ; str "{s}"'
                            else:
                                # maybe a pointer record
                                if o + 8 <= len(mm):
                                    p = struct.unpack_from("<Q", mm, o)[0]
                                    if 0xFFFFFFF000000000 <= p <= 0xFFFFFFFFF0000000:
                                        po = va2off(segs, p)
                                        ps = cstr(mm, po, 60) if po is not None else "?"
                                        extra = f"  ; ptr -> 0x{p:x} ({ps[:40]!r})"
                        pend[dst] = va
            elif insn.mnemonic in ("bl", "b") or insn.mnemonic.startswith("b."):
                for op in insn.operands:
                    if op.type == CS_OP_IMM:
                        extra = f"  ; -> 0x{op.imm:x}"
        mark = " <<<" if off2va(segs, center_off) == insn.address else ""
        safe = extra.encode("cp1252", "replace").decode("cp1252")
        print(f"  0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{safe}{mark}")


def main():
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    md.skipdata = True

    new_f = open(NEW, "rb")
    new = mmap.mmap(new_f.fileno(), 0, access=mmap.ACCESS_READ)
    segs_new = segments(new)

    # (1) search for packed RV_VA pointer
    print("== (1) packed pointer search for rv-assert string VA ==")
    needle = struct.pack("<Q", RV_VA)
    pos = 0
    found = []
    while True:
        i = new.find(needle, pos)
        if i < 0:
            break
        found.append(i)
        pos = i + 1
    print(f"  occurrences: {len(found)} -> {[hex(x) for x in found[:10]]}")
    for f in found[:4]:
        va = off2va(segs_new, f)
        segname = next((s[0] for s in segs_new if s[3] <= f < s[3] + s[5]), "?")
        print(f"  file 0x{f:x} va={hex(va) if va else '?'} seg={segname}")
        if va is None:
            continue
        # xref: adrp -> record page + add lo12 + ldr
        page = va & ~0xFFF
        lo12 = va & 0xFFF
        text = next(s for s in segs_new if s[0] == "__TEXT_EXEC")
        _, vmaddr, _, toff, tfsz = text
        want_add = 0x91000000 | (lo12 << 10)
        add_mask = 0xFFFFFC00
        hits = []
        for i in range(0, tfsz - 3, 4):
            w = struct.unpack_from("<I", new, toff + i)[0]
            if (w & add_mask) != want_add:
                continue
            for back in range(4, 132, 4):
                if i - back < 0:
                    break
                w2 = struct.unpack_from("<I", new, toff + i - back)[0]
                if w2 & 0x9F000000 == 0x90000000:
                    pc = vmaddr + (i - back)
                    if adrp_target(w2, pc) == page:
                        hits.append(vmaddr + i)
                        break
        print(f"    xrefs: {len(hits)} -> {[hex(h) for h in hits[:6]]}")
        for h in hits[:2]:
            dump_window(new, segs_new, va2off(segs_new, h), 0x100, 0x60, md,
                        f"24C69 rv-record xref 0x{h:x}")

    # (2) conditional-branch callers of 24B156 thunks
    old_f = open(OLD, "rb")
    old = mmap.mmap(old_f.fileno(), 0, access=mmap.ACCESS_READ)
    segs_old = segments(old)
    text_old = next(s for s in segs_old if s[0] == "__TEXT_EXEC")
    _, vm_old, _, toff_old, tfsz_old = text_old

    for label, thunk_va in THUNKS_24B156:
        print(f"\n== (2) cond/bl/b callers of {label} thunk 0x{thunk_va:x} (24B156) ==")
        callers = []
        for i in range(0, tfsz_old - 3, 4):
            w = struct.unpack_from("<I", old, toff_old + i)[0]
            pc = vm_old + i
            tgt = None
            if w & 0xFC000000 == 0x94000000:  # bl
                imm26 = w & 0x3FFFFFF
                if imm26 & (1 << 25):
                    imm26 -= 1 << 26
                tgt = pc + (imm26 << 2)
            elif w & 0xFF000010 == 0x54000000:  # b.<cond>
                imm19 = (w >> 5) & 0x7FFFF
                if imm19 & (1 << 18):
                    imm19 -= 1 << 19
                tgt = pc + (imm19 << 2)
            elif w & 0xFC000000 == 0x14000000:  # b
                imm26 = w & 0x3FFFFFF
                if imm26 & (1 << 25):
                    imm26 -= 1 << 26
                tgt = pc + (imm26 << 2)
            if tgt == thunk_va:
                callers.append(pc)
        print(f"  callers: {len(callers)} -> {[hex(c) for c in callers[:8]]}")
        for c in callers[:2]:
            dump_window(old, segs_old, va2off(segs_old, c), 0x140, 0x50, md,
                        f"24B156 {label} caller 0x{c:x}")

    new.close()
    new_f.close()
    old.close()
    old_f.close()
    print("\ndone")


if __name__ == "__main__":
    main()
