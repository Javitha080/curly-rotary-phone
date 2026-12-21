"""kc27_loc12: three validations/lookups:
(1) validate the raw branch decoder against a KNOWN branch (24B156
    0xa5d8f00 b.ne -> 0xa5d8f70 from the RACK dump);
(2) 24C69: search __TEXT_EXEC for a literal-pool QWORD 0xfffffff007436a74
    (LDR-literal reference to the rv-assert string) + widen adrp-back search
    for add #0xa74 to 4096 bytes;
(3) 24B156: find adrp+add materializing the thunk VA 0x88f0820 (indirect
    call pattern adrp/add/br) anywhere in __TEXT_EXEC.

Evidence: lab/logs/kc27_loc12.txt
"""
import mmap
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")
OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")

RV_VA = 0xFFFFFFF007436A74
THUNK_VA = 0xFFFFFFF0088F0820
KNOWN_SRC = 0xFFFFFFF00A5D8F00
KNOWN_TGT = 0xFFFFFFF00A5D8F70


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


def adrp_target(w, pc):
    if w & 0x9F000000 != 0x90000000:
        return None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x1FFFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= 1 << 21
    return (pc & ~0xFFF) + (imm << 12)


def branch_target(w, pc):
    """return target if bl/b/b.cond, else None"""
    if w & 0xFC000000 == 0x94000000:  # bl
        imm26 = w & 0x3FFFFFF
        if imm26 & (1 << 25):
            imm26 -= 1 << 26
        return pc + (imm26 << 2)
    if w & 0xFF000010 == 0x54000000:  # b.cond
        imm19 = (w >> 5) & 0x7FFFF
        if imm19 & (1 << 18):
            imm19 -= 1 << 19
        return pc + (imm19 << 2)
    if w & 0xFC000000 == 0x14000000:  # b
        imm26 = w & 0x3FFFFFF
        if imm26 & (1 << 25):
            imm26 -= 1 << 26
        return pc + (imm26 << 2)
    return None


def main():
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    md.skipdata = True

    old_f = open(OLD, "rb")
    old = mmap.mmap(old_f.fileno(), 0, access=mmap.ACCESS_READ)
    segs_old = segments(old)
    text_old = next(s for s in segs_old if s[0] == "__TEXT_EXEC")
    _, vm_old, _, toff_old, tfsz_old = text_old

    # (1) validate branch decoder
    print("== (1) branch-decoder validation ==")
    so = va2off(segs_old, KNOWN_SRC)
    w = struct.unpack_from("<I", old, so)[0]
    print(f"  word@0x{KNOWN_SRC:x} = 0x{w:08x} -> target {hex(branch_target(w, KNOWN_SRC) or 0)} "
          f"(expected 0x{KNOWN_TGT:x})")
    # and find ALL branches to KNOWN_TGT
    hits = []
    for i in range(0, tfsz_old - 3, 4):
        w = struct.unpack_from("<I", old, toff_old + i)[0]
        t = branch_target(w, vm_old + i)
        if t == KNOWN_TGT:
            hits.append(vm_old + i)
    print(f"  branches to 0x{KNOWN_TGT:x}: {len(hits)} -> {[hex(h) for h in hits[:5]]}")

    # (2) 24C69 literal-pool + wide adrp search
    new_f = open(NEW, "rb")
    new = mmap.mmap(new_f.fileno(), 0, access=mmap.ACCESS_READ)
    segs_new = segments(new)
    text_new = next(s for s in segs_new if s[0] == "__TEXT_EXEC")
    _, vm_new, _, toff_new, tfsz_new = text_new

    print("\n== (2a) literal-pool QWORD search (24C69 __TEXT_EXEC) ==")
    needle = struct.pack("<Q", RV_VA)
    pos = 0
    lp = []
    while True:
        i = new.find(needle, toff_new, toff_new + tfsz_new) if pos == 0 else new.find(needle, pos, toff_new + tfsz_new)
        if i < 0 or i >= toff_new + tfsz_new:
            break
        lp.append(vm_new + (i - toff_new))
        pos = i + 1
    print(f"  hits: {len(lp)} -> {[hex(x) for x in lp[:10]]}")

    print("\n== (2b) add #0xa74 with adrp within 4096 back (24C69) ==")
    want_add = 0x91000000 | (0xA74 << 10)
    add_mask = 0xFFFFFC00
    found = 0
    for i in range(0, tfsz_new - 3, 4):
        w = struct.unpack_from("<I", new, toff_new + i)[0]
        if (w & add_mask) != want_add:
            continue
        for back in range(4, 4100, 4):
            if i - back < 0:
                break
            w2 = struct.unpack_from("<I", new, toff_new + i - back)[0]
            if w2 & 0x9F000000 == 0x90000000:
                pc = vm_new + (i - back)
                if adrp_target(w2, pc) == (RV_VA & ~0xFFF):
                    print(f"  MATCH adrp@0x{pc:x} add@0x{vm_new + i:x} (back={back})")
                    found += 1
                    break
    print(f"  matches: {found}")

    # (3) 24B156: adrp+add materializing thunk VA
    print(f"\n== (3) adrp+add -> thunk 0x{THUNK_VA:x} (24B156) ==")
    page = THUNK_VA & ~0xFFF
    lo12 = THUNK_VA & 0xFFF
    want = 0x91000000 | (lo12 << 10)
    hits = []
    for i in range(0, tfsz_old - 3, 4):
        w = struct.unpack_from("<I", old, toff_old + i)[0]
        if (w & add_mask) != want:
            continue
        for back in range(4, 132, 4):
            if i - back < 0:
                break
            w2 = struct.unpack_from("<I", old, toff_old + i - back)[0]
            if w2 & 0x9F000000 == 0x90000000:
                pc = vm_old + (i - back)
                if adrp_target(w2, pc) == page:
                    hits.append((pc, vm_old + i))
                    break
    print(f"  pairs: {len(hits)}")
    for a, b in hits[:6]:
        # show following insn
        wo = va2off(segs_old, b)
        ins = list(md.disasm(bytes(old[wo:wo + 8]), b))
        seq = "; ".join(f"{x.mnemonic} {x.op_str}" for x in ins[:2])
        print(f"  adrp@0x{a:x} add@0x{b:x} next: {seq}")

    new.close()
    new_f.close()
    old.close()
    old_f.close()
    print("\ndone")


if __name__ == "__main__":
    main()
