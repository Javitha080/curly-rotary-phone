"""kc27_loc9:
(1) debug: for every add #0xa74 in 24C69 __TEXT_EXEC, print nearest adrp
    within 512 bytes back + its target page (find the real rv-assert ref);
(2) find callers (bl/b) of the 24B156 oob-thunk 0xfffffff0088f0820 ->
    dump the real vulnerable function with the size compare/copy;
(3) find callers of 24B156 rspAddress thunk 0xfffffff0088f07b8 region too.

Evidence: lab/logs/kc27_loc9.txt
"""
import mmap
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")
OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")

THUNKS_24B156 = [
    ("oobHdr.rspSize", 0xFFFFFFF0088F0820),
    ("rspAddress", 0xFFFFFFF0088F07B8),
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
            elif insn.mnemonic == "add" and len(insn.operands) >= 3:
                dst = insn.reg_name(insn.operands[0].reg)
                src = insn.reg_name(insn.operands[1].reg)
                if src in pend and insn.operands[2].type == CS_OP_IMM:
                    va = pend[src] + insn.operands[2].imm
                    o = va2off(segs, va)
                    if o is not None:
                        s = cstr(mm, o, 80)
                        if s.isprintable() and len(s) >= 4:
                            extra = f'  ; str "{s}"'
                    pend[dst] = va
            elif insn.mnemonic in ("bl", "b"):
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

    print("== (1) 24C69: all add #0xa74 + nearest adrp back ==")
    text = next(s for s in segs_new if s[0] == "__TEXT_EXEC")
    _, vmaddr, _, toff, tfsz = text
    want_add = 0x91000000 | (0xA74 << 10)
    add_mask = 0xFFFFFC00
    shown = 0
    for i in range(0, tfsz - 3, 4):
        w = struct.unpack_from("<I", new, toff + i)[0]
        if (w & add_mask) != want_add:
            continue
        # nearest adrp within 512 back
        best = None
        for back in range(4, 516, 4):
            if i - back < 0:
                break
            w2 = struct.unpack_from("<I", new, toff + i - back)[0]
            if w2 & 0x9F000000 == 0x90000000:
                pc = vmaddr + (i - back)
                tgt = adrp_target(w2, pc)
                if tgt is not None:
                    best = (i - back, tgt)
                    break
        add_va = vmaddr + i
        adrp_va = vmaddr + best[0] if best else None
        tgt = best[1] if best else None
        flag = "  <<< TARGET PAGE" if tgt == 0xFFFFFFF007436000 else ""
        if shown < 40 or tgt == 0xFFFFFFF007436000:
            print(f"  add@0x{add_va:x} adrp@{hex(adrp_va) if adrp_va else 'none'} "
                  f"page={hex(tgt) if tgt else '?'}{flag}")
        shown += 1
    print(f"  total add #0xa74 hits: {shown}")

    # (2) callers of 24B156 thunks
    old_f = open(OLD, "rb")
    old = mmap.mmap(old_f.fileno(), 0, access=mmap.ACCESS_READ)
    segs_old = segments(old)
    text_old = next(s for s in segs_old if s[0] == "__TEXT_EXEC")
    _, vm_old, _, toff_old, tfsz_old = text_old

    for label, thunk_va in THUNKS_24B156:
        print(f"\n== (2) callers of {label} thunk 0x{thunk_va:x} (24B156) ==")
        # bl = 100101 imm26 << 2 ; target = pc + sign_extend(imm26<<2)
        callers = []
        for i in range(0, tfsz_old - 3, 4):
            w = struct.unpack_from("<I", old, toff_old + i)[0]
            if w & 0xFC000000 != 0x94000000:
                continue
            imm26 = w & 0x3FFFFFF
            if imm26 & (1 << 25):
                imm26 -= 1 << 26
            pc = vm_old + i
            tgt = pc + (imm26 << 2)
            if tgt == thunk_va:
                callers.append(pc)
        print(f"  bl-callers: {len(callers)} -> {[hex(c) for c in callers[:8]]}")
        # b (unconditional) too: 000101 imm26
        bcallers = []
        for i in range(0, tfsz_old - 3, 4):
            w = struct.unpack_from("<I", old, toff_old + i)[0]
            if w & 0xFC000000 != 0x14000000:
                continue
            imm26 = w & 0x3FFFFFF
            if imm26 & (1 << 25):
                imm26 -= 1 << 26
            pc = vm_old + i
            tgt = pc + (imm26 << 2)
            if tgt == thunk_va:
                bcallers.append(pc)
        print(f"  b-callers: {len(bcallers)} -> {[hex(c) for c in bcallers[:8]]}")
        for c in (callers + bcallers)[:3]:
            co = va2off(segs_old, c)
            dump_window(old, segs_old, co, 0x150, 0x60, md,
                        f"24B156 {label} caller 0x{c:x}")

    new.close()
    new_f.close()
    old.close()
    old_f.close()
    print("\ndone")


if __name__ == "__main__":
    main()
