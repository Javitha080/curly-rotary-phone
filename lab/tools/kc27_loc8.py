"""kc27_loc8: (1) for each of the 298 adrp->0x7436000 hits in 24C69, find one
with a following add lo12=0xa74 (the rv->_commandHeader assert) and dump the
function; (2) dump the 24B156 neighborhood at file 0x42e340 (oobHdr strings)
to see what asserts the vulnerable build has; (3) xref the distinctive 24B156
oob assert string to get the vulnerable function.

Evidence: lab/logs/kc27_loc8.txt
"""
import mmap
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")
OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")

TARGET_PAGE = 0xFFFFFFF007436000
WANT_LO12 = 0xA74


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


def cstr(mm, off, n=120):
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


def find_rv_pair(mm, segs, want_page, lo12):
    text = next(s for s in segs if s[0] == "__TEXT_EXEC")
    _, vmaddr, _, fileoff, filesize = text
    want_add = 0x91000000 | ((lo12 & 0xFFF) << 10)
    add_mask = 0xFFFFFC00
    pairs = []
    for i in range(0, filesize - 3, 4):
        w = struct.unpack_from("<I", mm, fileoff + i)[0]
        if w & 0x9F000000 != 0x90000000:
            continue
        pc = vmaddr + i
        if adrp_target(w, pc) != want_page:
            continue
        for j in range(i + 4, min(i + 64, filesize - 3), 4):
            w2 = struct.unpack_from("<I", mm, fileoff + j)[0]
            if (w2 & add_mask) == want_add:
                pairs.append((fileoff + i, fileoff + j))
                break
    return pairs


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


def string_neighbors(mm, off, span=0x500):
    start = max(off - span, 0)
    end = off + span
    i = start
    out = []
    while i < end:
        if 0x20 <= mm[i] < 0x7F:
            j = i
            while j < end and 0x20 <= mm[j] < 0x7F:
                j += 1
            if j - i >= 6:
                out.append((i, bytes(mm[i:j]).decode("latin1")))
            i = j + 1
        else:
            i += 1
    return out


def main():
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    md.skipdata = True

    new_f = open(NEW, "rb")
    new = mmap.mmap(new_f.fileno(), 0, access=mmap.ACCESS_READ)
    segs_new = segments(new)

    print("== (1) rv-assert adrp+add pair in 24C69 ==")
    pairs = find_rv_pair(new, segs_new, TARGET_PAGE, WANT_LO12)
    print(f"  pairs={len(pairs)}")
    for adrp_off, add_off in pairs:
        print(f"  adrp@0x{off2va(segs_new, adrp_off):x} add@0x{off2va(segs_new, add_off):x}")
    for adrp_off, add_off in pairs[:2]:
        dump_window(new, segs_new, add_off, 0x180, 0x80, md,
                    f"24C69 rv-assert site 0x{off2va(segs_new, add_off):x}")

    # (2) 24B156 neighborhood
    old_f = open(OLD, "rb")
    old = mmap.mmap(old_f.fileno(), 0, access=mmap.ACCESS_READ)
    segs_old = segments(old)
    print("\n== (2) 24B156 oobHdr neighborhood (file 0x42e340) ==")
    for o, s in string_neighbors(old, 0x42e340, 0x400):
        print(f"  0x{o:x}: {s[:110]!r}")

    # (3) xref a distinctive 24B156 oob string
    for probe in [b"oobHdr.rspSize", b"rspAddress", b"_rspPayload"]:
        o = old.find(probe)
        print(f"\n  probe {probe.decode()!r} 24B156={'ABSENT' if o < 0 else hex(o)}")
        if o < 0:
            continue
        # find full assert string containing it
        start = old.rfind(b'"', max(o - 200, 0), o)
        if start < 0:
            start = o
        full = cstr(old, start, 200)
        print(f"    full: {full[:150]!r}")
        str_va = off2va(segs_old, start)
        if str_va is None:
            continue
        pairs_b = find_rv_pair(old, segs_old, str_va & ~0xFFF, str_va & 0xFFF)
        print(f"    pairs={len(pairs_b)}")
        for adrp_off, add_off in pairs_b[:2]:
            print(f"    adrp@0x{off2va(segs_old, adrp_off):x} add@0x{off2va(segs_old, add_off):x}")
        for adrp_off, add_off in pairs_b[:1]:
            dump_window(old, segs_old, add_off, 0x180, 0x80, md,
                        f"24B156 oob-assert site 0x{off2va(segs_old, add_off):x}")

    new.close()
    new_f.close()
    old.close()
    old_f.close()
    print("\ndone")


if __name__ == "__main__":
    main()
