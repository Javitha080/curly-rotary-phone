"""kc27_loc11:
(1) 24C69: dump the 6 instructions following EVERY adrp -> 0x7436000 (first
    15 + all with distinctive lo12s) to reveal how the rv-assert string is
    reached (delta-add? table?);
(2) 24B156: search __DATA_CONST/__DATA for the packed thunk VA 0x88f0820 ->
    if a pointer table exists, xref it from code.

Evidence: lab/logs/kc27_loc11.txt
"""
import mmap
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")
OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")

TARGET_PAGE = 0xFFFFFFF007436000
THUNK_VA = 0xFFFFFFF0088F0820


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


def main():
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    md.skipdata = True

    new_f = open(NEW, "rb")
    new = mmap.mmap(new_f.fileno(), 0, access=mmap.ACCESS_READ)
    segs_new = segments(new)
    text = next(s for s in segs_new if s[0] == "__TEXT_EXEC")
    _, vmaddr, _, toff, tfsz = text

    print("== (1) instructions after adrp -> 0x7436000 (24C69) ==")
    count = 0
    lo12_hist = {}
    for i in range(0, tfsz - 3, 4):
        w = struct.unpack_from("<I", new, toff + i)[0]
        if w & 0x9F000000 != 0x90000000:
            continue
        pc = vmaddr + i
        if adrp_target(w, pc) != TARGET_PAGE:
            continue
        count += 1
        # decode next 6 insns
        seq = []
        for j in range(0, 24, 4):
            w2 = struct.unpack_from("<I", new, toff + i + j)[0]
            ins = list(md.disasm(struct.pack("<I", w2), pc + j))
            if ins:
                seq.append(f"{ins[0].mnemonic} {ins[0].op_str}")
                if ins[0].mnemonic == "add" and len(ins[0].operands) >= 3 and ins[0].operands[2].type == CS_OP_IMM:
                    lo12_hist[ins[0].operands[2].imm] = lo12_hist.get(ins[0].operands[2].imm, 0) + 1
        if count <= 15:
            print(f"  adrp@0x{pc:x}: " + " | ".join(seq[:6]))
    print(f"  total adrp hits: {count}")
    print(f"  add-imm histogram after these adrps: "
          f"{ {hex(k): v for k, v in sorted(lo12_hist.items(), key=lambda kv: -kv[1])[:20]} }")

    # (2) packed thunk pointer search in 24B156
    old_f = open(OLD, "rb")
    old = mmap.mmap(old_f.fileno(), 0, access=mmap.ACCESS_READ)
    segs_old = segments(old)
    needle = struct.pack("<Q", THUNK_VA)
    pos = 0
    found = []
    while True:
        i = old.find(needle, pos)
        if i < 0:
            break
        found.append(i)
        pos = i + 1
    print(f"\n== (2) packed thunk ptr 0x{THUNK_VA:x} in 24B156: {len(found)} hits ==")
    for f in found[:8]:
        va = off2va(segs_old, f)
        segname = next((s[0] for s in segs_old if s[3] <= f < s[3] + s[5]), "?")
        print(f"  file 0x{f:x} va={hex(va) if va else '?'} seg={segname}")

    # also try nearby thunk starts (adjust by ±4..0x30) in case my start is off
    for delta in range(-0x10, 0x34, 4):
        v = THUNK_VA + delta
        n2 = struct.pack("<Q", v)
        i = old.find(n2)
        if i >= 0:
            va = off2va(segs_old, i)
            print(f"  variant 0x{v:x} found at file 0x{i:x} va={hex(va) if va else '?'}")

    new.close()
    new_f.close()
    old.close()
    old_f.close()
    print("\ndone")


if __name__ == "__main__":
    main()
