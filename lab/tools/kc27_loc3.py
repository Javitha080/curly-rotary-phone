"""kc27_loc3: prove the vulnerable-side RACK/TCP code on 24B156.

The 24C69 fix added guards around tcp_rack_output segment accounting:
  - subs w9, w9, w23 ; b.lo -> log 'bytes_lost smaller than clamped' ; w9=0
  - log 'clamp partial-below RACK segment ...'
  - log "segment end(%u) can't be smaller than segment start(%u)"
The OLD wording string 'stale RACK segment ... below snd_una' exists only in
24B156 -> xref it to get the exact vulnerable function, dump site-centered
windows on both builds and diff the arithmetic.

Also presence-check the TCP strings both sides (m_pullup, bad data offset).

Evidence: lab/logs/kc27_loc3.txt
"""
import mmap
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM, CS_OP_MEM

OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")
NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")

PRESENCE = [
    b"stale RACK segment",
    b"segment end(%u) can't be smaller than segment start(%u)",
    b"clamp partial-below RACK segment",
    b"bytes_lost (%u) smaller than clamped length",
    b"bad TCP data offset",
    b"m_pullup %d failed",
]

# (side, label, needle) -> xref + site-centered dump
XREFS = [
    ("24B156", "old-stale-RACK", b"stale RACK segment"),
    ("24B156", "tcp_rack_output", b"tcp_rack_output"),
    ("24C69", "tcp_rack_output", b"tcp_rack_output"),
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


def u32(mm, off):
    return struct.unpack_from("<I", mm, off)[0]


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


def find_add_sites(mm, segs, lo12):
    text = next(s for s in segs if s[0] == "__TEXT_EXEC")
    _, _, _, toff, tfsz = text
    want = 0x91000000 | ((lo12 & 0xFFF) << 10)
    mask = 0xFFFFFC00
    view = memoryview(mm)[toff:toff + tfsz]
    hits = []
    for i in range(0, len(view) - 3, 4):
        w = view[i] | (view[i + 1] << 8) | (view[i + 2] << 16) | (view[i + 3] << 24)
        if (w & mask) == want:
            hits.append(toff + i)
    return hits


def confirm_adrp(mm, segs, add_off, str_va):
    want_page = str_va & ~0xFFF
    for back in range(4, 68, 4):
        pc_off = add_off - back
        if pc_off < 0:
            break
        pc_va = off2va(segs, pc_off)
        if pc_va is None:
            continue
        if adrp_target(u32(mm, pc_off), pc_va) == want_page:
            return True
    return False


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

    old_f = open(OLD, "rb")
    old = mmap.mmap(old_f.fileno(), 0, access=mmap.ACCESS_READ)
    new_f = open(NEW, "rb")
    new = mmap.mmap(new_f.fileno(), 0, access=mmap.ACCESS_READ)
    segs_old = segments(old)
    segs_new = segments(new)

    print("== presence ==")
    for needle in PRESENCE:
        o = old.find(needle)
        n = new.find(needle)
        print(f"  {needle[:52].decode():54s} 24B156={'ABSENT' if o < 0 else hex(o):10s} "
              f"24C69={'ABSENT' if n < 0 else hex(n)}")

    for side, label, needle in XREFS:
        mm, segs = (old, segs_old) if side == "24B156" else (new, segs_new)
        noff = mm.find(needle)
        if noff < 0:
            print(f"\n[{side} {label}] needle absent")
            continue
        str_va = off2va(segs, noff)
        hits = find_add_sites(mm, segs, str_va & 0xFFF)
        conf = [h for h in hits if confirm_adrp(mm, segs, h, str_va)]
        print(f"\n[{side} {label}] str@0x{str_va:x} add-hits={len(hits)} confirmed={len(conf)}")
        for h in conf[:3]:
            print(f"  site va=0x{off2va(segs, h):x}")
        for h in conf[:3]:
            dump_window(mm, segs, h, 0x1a0, 0x60, md,
                        f"{side} {label} site 0x{off2va(segs, h):x}")

    for mm, f in ((old, old_f), (new, new_f)):
        mm.close()
        f.close()
    print("\ndone")


if __name__ == "__main__":
    main()
