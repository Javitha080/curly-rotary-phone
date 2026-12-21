"""kc27_loc7: locate the AFKEP assert xref. __PRELINK_TEXT (12MB) may hold
kext text - scan ALL plausible code segments for adrp -> page 0x7436000
(the rv->_commandHeader string page) and dump what follows. Also sample-
disassemble __PRELINK_TEXT to prove/disprove it is code.

Evidence: lab/logs/kc27_loc7.txt
"""
import mmap
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")
OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")

TARGET_PAGE = 0xFFFFFFF007436000  # rv->_commandHeader string page (24C69)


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


def scan_segment_for_page(mm, segs, seg_name, want_page, md):
    seg = next((s for s in segs if s[0] == seg_name), None)
    if seg is None:
        print(f"  segment {seg_name} missing")
        return
    _, vmaddr, vmsize, fileoff, filesize = seg
    print(f"  scanning {seg_name} file 0x{fileoff:x}+0x{filesize:x}")
    hits = []
    for i in range(0, filesize - 3, 4):
        w = struct.unpack_from("<I", mm, fileoff + i)[0]
        if w & 0x9F000000 != 0x90000000:
            continue
        pc = vmaddr + i
        if adrp_target(w, pc) == want_page:
            hits.append(fileoff + i)
    print(f"    adrp->page hits: {len(hits)}")
    for h in hits[:6]:
        va = off2va(segs, h)
        print(f"    adrp@0x{va:x} following:")
        pend = {}
        for insn in md.disasm(bytes(mm[h:h + 40]), va):
            extra = ""
            if insn.mnemonic == "adrp":
                for op in insn.operands:
                    if op.type == CS_OP_IMM:
                        pend[insn.reg_name(insn.operands[0].reg)] = op.imm
            elif insn.mnemonic == "add" and len(insn.operands) >= 3:
                dst = insn.reg_name(insn.operands[0].reg)
                src = insn.reg_name(insn.operands[1].reg)
                if src in pend and insn.operands[2].type == CS_OP_IMM:
                    extra = f"  ; -> 0x{pend[src] + insn.operands[2].imm:x}"
                    pend[dst] = pend[src] + insn.operands[2].imm
            elif insn.mnemonic in ("bl", "b"):
                for op in insn.operands:
                    if op.type == CS_OP_IMM:
                        extra = f"  ; -> 0x{op.imm:x}"
            print(f"      0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{extra}")


def sample_decode(mm, segs, seg_name, md, offsets):
    seg = next((s for s in segs if s[0] == seg_name), None)
    _, vmaddr, vmsize, fileoff, filesize = seg
    print(f"\n  sample decode {seg_name}:")
    for rel in offsets:
        if rel >= filesize:
            continue
        off = fileoff + rel
        va = vmaddr + rel
        insns = list(md.disasm(bytes(mm[off:off + 32]), va))
        good = sum(1 for i in insns if i.size == 4 and i.mnemonic not in ("", "(bad)"))
        first = f"{insns[0].mnemonic} {insns[0].op_str}" if insns else "none"
        print(f"    +0x{rel:x} (va 0x{va:x}): {good}/8 valid, first: {first}")


def main():
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    md.skipdata = True

    new_f = open(NEW, "rb")
    new = mmap.mmap(new_f.fileno(), 0, access=mmap.ACCESS_READ)
    segs = segments(new)

    print("== segments (code candidates) ==")
    for name, vmaddr, vmsize, fileoff, filesize in segs:
        print(f"  {name:20s} vm=0x{vmaddr:x} file=0x{fileoff:x}+0x{filesize:x}")

    print("\n== is __PRELINK_TEXT code? ==")
    sample_decode(new, segs, "__PRELINK_TEXT", md, [0x10000, 0x100000, 0x400000, 0x800000, 0xB00000])
    sample_decode(new, segs, "__TEXT_EXEC", md, [0x100000])

    print("\n== adrp -> 0x7436000 across segments (24C69) ==")
    for seg_name in ("__TEXT_EXEC", "__PRELINK_TEXT", "__TEXT", "__TEXT_BOOT_EXEC", "__DATA_CONST", "__DATA"):
        scan_segment_for_page(new, segs, seg_name, TARGET_PAGE, md)

    new.close()
    new_f.close()
    print("\ndone")


if __name__ == "__main__":
    main()
