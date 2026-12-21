"""kc132409_dec2: locate vnode link-lock assert sites via byte pattern (no
full-text disasm - capstone OOMs on the 18MB __TEXT_EXEC slice).

Pattern: `add xN, xM, #lo12(strVA)` = 0x91000000 | (lo12<<10), mask
0xFFFFFC1F (Rn/Rd free). Confirm the preceding insn is `adrp x?, #page`.
Then dump a small annotated window around each confirmed site.

Targets:
  24C69: vnode_link_lock_suspended (lo12 0xd09) <- THE fix (132409)
         vnode_link_lock           (lo12 0xd69)
         vnode_link_lock_wait      (lo12 0xd23)
  24B156: vnode_link_lock          (lo12 0xa15)
          vnode_link_lock_wait     (lo12 0x9cf)

Evidence: lab/logs/kc132409_dec2.txt
"""
import mmap
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM, CS_OP_MEM

OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")
NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")

TARGETS = {
    "24C69": [
        ("vnode_link_lock_suspended", 0x5ad09),
        ("vnode_link_lock", 0x5ad69),
        ("vnode_link_lock_wait", 0x5ad23),
    ],
    "24B156": [
        ("vnode_link_lock", 0x5aa15),
        ("vnode_link_lock_wait", 0x5a9cf),
    ],
}
FILES = {"24B156": OLD, "24C69": NEW}


def segments(mm) -> list[tuple[str, int, int, int, int]]:
    hdr = mm[:32]
    ncmds = struct.unpack_from("<I", hdr, 16)[0]
    off = 32
    segs = []
    for _ in range(ncmds):
        lh = mm[off:off + 72]
        cmd, cmdsz = struct.unpack_from("<II", lh, 0)
        if cmd == 0x19:
            name = lh[8:24].split(b"\0")[0].decode()
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", lh, 24)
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
    imm = ((immhi << 2) | immlo)
    if imm & (1 << 20):
        imm -= 1 << 21
    return (pc & ~0xFFF) + (imm << 12)


def find_add_sites(mm, segs, text_name: str, lo12: int) -> list[int]:
    text = next(s for s in segs if s[0] == text_name)
    _, tvma, _, toff, tfsz = text
    want = 0x91000000 | ((lo12 & 0xFFF) << 10)
    mask = 0xFFFFFC00  # clear Rn(9:5) and Rd(4:0)
    hits = []
    # scan 4-byte aligned over text file range using memoryview for speed
    view = memoryview(mm)[toff:toff + tfsz]
    for i in range(0, len(view) - 3, 4):
        w = view[i] | (view[i + 1] << 8) | (view[i + 2] << 16) | (view[i + 3] << 24)
        if (w & mask) == want:
            hits.append(toff + i)
    return hits


def confirm_adrp(mm, segs, add_off: int, str_va: int) -> bool:
    want_page = str_va & ~0xFFF
    for back in range(4, 68, 4):  # up to 16 instructions back
        pc_off = add_off - back
        if pc_off < 0:
            break
        w = u32(mm, pc_off)
        pc_va = off2va(segs, pc_off)
        if pc_va is None:
            continue
        t = adrp_target(w, pc_va)
        if t == want_page:
            return True
    return False


def dump_window(mm, segs, center_off: int, before: int, after: int, md, title: str) -> None:
    start = max(center_off - before, 0)
    end = center_off + after
    start_va = off2va(segs, start)
    print(f"\n== {title} ==")
    pend = {}
    data = bytes(mm[start:end])
    for insn in md.disasm(data, start_va):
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

    handles = {}
    for label, path in FILES.items():
        f = open(path, "rb")
        mm = mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ)
        handles[label] = (mm, f, segments(mm))

    for label in ("24C69", "24B156"):
        mm, f, segs = handles[label]
        print(f"\n######## {label} ########")
        for name, str_off in TARGETS[label]:
            str_va = off2va(segs, str_off)
            hits = find_add_sites(mm, segs, "__TEXT_EXEC", str_va & 0xFFF)
            conf = [h for h in hits if confirm_adrp(mm, segs, h, str_va)]
            print(f"\n[{name}] str_va=0x{str_va:x} add-hits={len(hits)} confirmed={len(conf)}")
            for h in conf:
                print(f"  site va=0x{off2va(segs, h):x}")
            for h in conf[:2]:
                dump_window(mm, segs, h, 0x100, 0x60, md, f"{label} {name} @0x{off2va(segs, h):x}")

    for mm, f, _ in handles.values():
        mm.close()
        f.close()
    print("\ndone")


if __name__ == "__main__":
    main()
