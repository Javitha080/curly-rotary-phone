"""kc27_loc6: (1) string-table context around the rv->_commandHeader assert to
identify its source file/function; (2) adrp-page-based xref for it in 24C69
(add-imm confirm failed - widen); (3) all feth/ipsec strings in 24B156 (old
API surface for 132463); (4) xref feth_ipsec_offload_sa_add in 24B156.

Evidence: lab/logs/kc27_loc6.txt
"""
import mmap
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM, CS_OP_MEM

OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")
NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")

RV_STR = b"rv->_commandHeader.maxRspSize <= rv->_oobHdr.rspSize"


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


def u32(mm, off):
    return struct.unpack_from("<I", mm, off)[0]


def cstr(mm, off, n=140):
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


def adrp_page_scan(mm, segs, want_page, lo12, span=320):
    """find adrp targeting want_page, then ANY add with that lo12 within span."""
    text = next(s for s in segs if s[0] == "__TEXT_EXEC")
    _, _, _, toff, tfsz = text
    want_add = 0x91000000 | ((lo12 & 0xFFF) << 10)
    add_mask = 0xFFFFFC00
    found = []
    view = memoryview(mm)[toff:toff + tfsz]
    n = len(view)
    for i in range(0, n - 3, 4):
        w = view[i] | (view[i + 1] << 8) | (view[i + 2] << 16) | (view[i + 3] << 24)
        if w & 0x9F000000 != 0x90000000:
            continue
        pc_va = off2va(segs, toff + i)
        if pc_va is None or adrp_target(w, pc_va) != want_page:
            continue
        # scan forward for the add (any Rd/Rn)
        for j in range(i + 4, min(i + span, n - 3), 4):
            w2 = view[j] | (view[j + 1] << 8) | (view[j + 2] << 16) | (view[j + 3] << 24)
            if (w2 & add_mask) == want_add:
                found.append((toff + i, toff + j))
                break
    return found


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


def string_neighbors(mm, off, span=0x700):
    """print printable C-strings in [off-span, off+span]"""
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

    old_f = open(OLD, "rb")
    old = mmap.mmap(old_f.fileno(), 0, access=mmap.ACCESS_READ)
    new_f = open(NEW, "rb")
    new = mmap.mmap(new_f.fileno(), 0, access=mmap.ACCESS_READ)
    segs_old = segments(old)
    segs_new = segments(new)

    # ---- (1) rv-oob string context ----
    rv_off = new.find(RV_STR)
    print(f"== rv-oob string context (24C69 file 0x{rv_off:x}) ==")
    for o, s in string_neighbors(new, rv_off):
        print(f"  0x{o:x}: {s[:120]!r}")

    # same region in 24B156 (file offset differs - find a neighbor anchor)
    print("\n== same-neighborhood strings in 24B156 (search distinctive ones) ==")
    for probe in [b"maxRspSize", b"oobHdr", b"commandHeader"]:
        o = old.find(probe)
        n = new.find(probe)
        print(f"  {probe.decode():16s} 24B156={'ABSENT' if o < 0 else hex(o)} 24C69={'ABSENT' if n < 0 else hex(n)}")

    # ---- (2) adrp-page xref rv-oob in 24C69 ----
    rv_va = off2va(segs_new, rv_off)
    print(f"\n== rv-oob adrp-page xref 24C69 (page 0x{rv_va & ~0xFFF:x} lo12 0x{rv_va & 0xFFF:x}) ==")
    pairs = adrp_page_scan(new, segs_new, rv_va & ~0xFFF, rv_va & 0xFFF)
    print(f"  pairs={len(pairs)}")
    for adrp_off, add_off in pairs:
        print(f"  adrp@0x{off2va(segs_new, adrp_off):x} add@0x{off2va(segs_new, add_off):x}")
    for adrp_off, add_off in pairs[:3]:
        dump_window(new, segs_new, add_off, 0x120, 0x60, md,
                    f"24C69 rv-oob site 0x{off2va(segs_new, add_off):x}")

    # ---- (3) 24B156 feth/ipsec string surface ----
    print("\n== 24B156 feth/ipsec strings ==")
    i = 0
    while True:
        i = old.find(b"feth", i)
        if i < 0:
            break
        s = cstr(old, i, 90)
        print(f"  0x{i:x}: {s!r}")
        i += 4
    i = 0
    seen = set()
    while True:
        i = old.find(b"ipsec", i)
        if i < 0:
            break
        s = cstr(old, i, 70)
        if s not in seen and ("offload" in s or "feth" in s or "sa_" in s or "delete" in s or "cleanup" in s or "purge" in s):
            seen.add(s)
            print(f"  0x{i:x}: {s!r}")
        i += 5

    # ---- (4) xref feth_ipsec_offload_sa_add in 24B156 ----
    needle = b"feth_ipsec_offload_sa_add"
    noff = old.find(needle)
    if noff >= 0:
        str_va = off2va(segs_old, noff)
        print(f"\n== 24B156 xref feth_ipsec_offload_sa_add str@0x{str_va:x} ==")
        pairs = adrp_page_scan(old, segs_old, str_va & ~0xFFF, str_va & 0xFFF)
        print(f"  pairs={len(pairs)}")
        for adrp_off, add_off in pairs[:4]:
            print(f"  add@0x{off2va(segs_old, add_off):x}")
        for adrp_off, add_off in pairs[:2]:
            dump_window(old, segs_old, add_off, 0xe0, 0x60, md,
                        f"24B156 sa_add site 0x{off2va(segs_old, add_off):x}")

    for mm, f in ((old, old_f), (new, new_f)):
        mm.close()
        f.close()
    print("\ndone")


if __name__ == "__main__":
    main()
