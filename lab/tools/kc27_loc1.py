"""kc27_loc1: localize the 24C69 fix sites for our CVE chain candidates.

Part A - presence both sides: CoreIO (132539 stage-1 leak), key_offload /
feth_ipsec (132463 double-free), xnu netkey source paths.
Part B - add-site scan + window dump in 24C69 for:
  1. rv->_commandHeader.maxRspSize <= rv->_oobHdr.rspSize   (OOB hdr check)
  2. %s: bad TCP data offset                                 (TCP validation)
  3. Subtraction underflow: 0x%llx - 0x%llx                  (checked arith)
  4. clamp partial-below RACK segment                        (132460 RACK)
  5. bytes_lost (%u) smaller than clamped length             (132460 RACK)
  6. Invalid vmo_snapshot_policy value                       (132460 vmo)
  7. !upl->is_copyout_from                                   (132537 UPL)
  8. Attempted fault on a copy of a file beyond snapshotted  (132460 vmo)
  9. key_offload_delete                                      (132463)
 10. feth_ipsec_obj_purge                                    (132463)

Same machinery as kc132409_dec2 (add-imm pattern + adrp confirm, no full
disasm - capstone OOMs on the 43MB __TEXT_EXEC).

Evidence: lab/logs/kc27_loc1.txt
"""
import mmap
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM, CS_OP_MEM

OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")
NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")

NEEDLES_24C69 = [
    ("132539?", b'rv->_commandHeader.maxRspSize <= rv->_oobHdr.rspSize'),
    ("tcp", b'%s: bad TCP data offset'),
    ("arith", b'Subtraction underflow: 0x%llx - 0x%llx'),
    ("132460-rack", b'clamp partial-below RACK segment'),
    ("132460-rack", b'bytes_lost (%u) smaller than clamped length'),
    ("132460-vmo", b'Invalid vmo_snapshot_policy value'),
    ("132537-upl", b'!upl->is_copyout_from'),
    ("132460-vmo", b'Attempted fault on a copy of a file beyond snapshotted file size'),
    ("132463", b'key_offload_delete'),
    ("132463", b'feth_ipsec_obj_purge'),
]
PRESENCE = [
    b"CoreIO", b"Sources/CoreIO", b"key_offload", b"feth_ipsec",
    b"Sources/xnu/bsd/netkey", b"ipsec_offload",
]


def segments(mm) -> list[tuple[str, int, int, int, int]]:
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


def u32(mm, off: int) -> int:
    return struct.unpack_from("<I", mm, off)[0]


def adrp_target(w: int, pc: int) -> int | None:
    if w & 0x9F000000 != 0x90000000:
        return None
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x1FFFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= 1 << 21
    return (pc & ~0xFFF) + (imm << 12)


def find_add_sites(mm, segs, lo12: int) -> list[int]:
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


def confirm_adrp(mm, segs, add_off: int, str_va: int) -> bool:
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


def dump_window(mm, segs, center_off: int, before: int, after: int, md, title: str) -> None:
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
                        e = mm.find(b"\0", o, o + 90)
                        s = bytes(mm[o:e if e >= 0 else o + 90]).decode("latin1")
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


def main() -> None:
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    md.skipdata = True

    old_f = open(OLD, "rb")
    old = mmap.mmap(old_f.fileno(), 0, access=mmap.ACCESS_READ)
    new_f = open(NEW, "rb")
    new = mmap.mmap(new_f.fileno(), 0, access=mmap.ACCESS_READ)
    segs_old = segments(old)
    segs_new = segments(new)

    print("== Part A: presence ==")
    for needle in PRESENCE:
        o = old.find(needle)
        n = new.find(needle)
        print(f"  {needle.decode():32s} 24B156={'ABSENT' if o < 0 else hex(o):10s} "
              f"24C69={'ABSENT' if n < 0 else hex(n)}")

    print("\n== Part B: 24C69 fix-site localization ==")
    for cve, needle in NEEDLES_24C69:
        noff = new.find(needle)
        if noff < 0:
            print(f"\n[{cve}] {needle[:50]!r}: NOT FOUND in 24C69")
            continue
        nva = off2va(segs_new, noff)
        hits = find_add_sites(new, segs_new, nva & 0xFFF)
        conf = [h for h in hits if confirm_adrp(new, segs_new, h, nva)]
        print(f"\n[{cve}] {needle[:60]!r} str_va=0x{nva:x} add-hits={len(hits)} "
              f"confirmed={len(conf)}")
        for h in conf:
            print(f"  site va=0x{off2va(segs_new, h):x}")
        for h in conf[:2]:
            dump_window(new, segs_new, h, 0xc0, 0x50, md,
                        f"24C69 {cve} {needle[:40].decode('latin1')} @0x{off2va(segs_new, h):x}")

    for mm, f in ((old, old_f), (new, new_f)):
        mm.close()
        f.close()
    print("\ndone")


if __name__ == "__main__":
    main()
