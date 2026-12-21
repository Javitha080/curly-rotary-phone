"""kc27_loc2: (1) resolve anchor strings seen in the 24C69 dumps, (2) find the
24B156 counterpart of tcp_rack_output and dump it to prove the underflow guard
is absent (vulnerable side), (3) dump the full 24C69 tcp_rack function with
proper function bounds (walk back to pacibsp).

Vulnerable-side proof target (from kc27_loc1):
  24C69 tcp_rack_output has   subs w9,w9,w23 ; b.lo -> log + w9=0  (guard)
  24B156 should have a raw sub/str with NO guard -> bytes_lost wraps.

Evidence: lab/logs/kc27_loc2.txt
"""
import mmap
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM, CS_OP_MEM

OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")
NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")

# string anchors to resolve: (label, fileoff-or-None, va-or-None, side)
ANCHORS = [
    ("24C69 file-arg @0x8000", "24C69", 0x8000, None),
    ("24B156 file-arg @0x8000", "24B156", 0x8000, None),
    ("24C69 funcname 0xadb8f30", "24C69", None, 0xfffffff00adb8f30),
    ("24C69 rack-fmt 0x707e473(x0)", "24C69", None, 0xfffffff00707e473),
    ("24C69 rack-clamp-fmt 0x707e4c1", "24C69", None, 0xfffffff00707e4c1),
    ("24C69 rack-bytes_fmt 0x707e504", "24C69", None, 0xfffffff00707e504),
    ("24C69 rack-fmt2 0x70dc442", "24C69", None, 0xfffffff0070dc442),
    ("24C69 tcp-offset-fmt 0x70c5b89", "24C69", None, 0xfffffff0070c5b89),
    ("24C69 tcp-offset-fmt2 0x70c5b72", "24C69", None, 0xfffffff0070c5b72),
    ("24C69 feth-fmt 0x70c83d8", "24C69", None, 0xfffffff0070c83d8),
    ("24C69 feth-file 0x706800f", "24C69", None, 0xfffffff00706800f),
    ("24C69 feth-fn 0x7067eaa", "24C69", None, 0xfffffff007067eaa),
    ("24C69 ko-file 0x708a805", "24C69", None, 0xfffffff00708a805),
    ("24C69 ko-fn 0x708a1df", "24C69", None, 0xfffffff00708a1df),
    ("24C69 ko-str 0x708b04c(key_offload_delete)", "24C69", None, 0xfffffff00708b04c),
    ("24B156 feth-first 0x6301e", "24B156", 0x6301e, None),
    ("24C69 feth-first 0x63e6b", "24C69", 0x63e6b, None),
    ("24B156 rack-output 0x7955c", "24B156", 0x7955c, None),
    ("24C69 rack-output 0x7a473", "24C69", 0x7a473, None),
    ("24B156 netkey-path 0x852b7", "24B156", 0x852b7, None),
    ("24C69 netkey-path 0x8623c", "24C69", 0x8623c, None),
]

# cross-build: locate tcp_rack_output log-site anchor in 24B156
XREF_24B156 = ("tcp_rack_output", 0x7955c)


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


def cstr(mm, off: int, n: int = 110) -> str:
    end = mm.find(b"\0", off, off + n)
    return bytes(mm[off:end if end >= 0 else off + n]).decode("latin1")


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


PACIBSP = 0xD503233F


def func_start(mm, segs, va: int) -> int:
    """walk back to nearest pacibsp (function prologue marker)."""
    off = va2off(segs, va)
    text = next(s for s in segs if s[0] == "__TEXT_EXEC")
    lo = text[3]
    for o in range(off, lo, -4):
        if u32(mm, o) == PACIBSP:
            return o
    return off


def dump_window(mm, segs, start_off: int, size: int, md, title: str) -> None:
    start_va = off2va(segs, start_off)
    print(f"\n== {title} == (fn start candidate 0x{start_va:x}, {size} bytes)")
    pend = {}
    for insn in md.disasm(bytes(mm[start_off:start_off + size]), start_va):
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
        safe = extra.encode("cp1252", "replace").decode("cp1252")
        print(f"  0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{safe}")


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

    print("== anchor strings ==")
    for label, side, off, va in ANCHORS:
        mm, segs = (new, segs_new) if side == "24C69" else (old, segs_old)
        if off is None:
            off = va2off(segs, va)
        if off is None:
            print(f"  {label:42s} -> UNRESOLVED")
            continue
        print(f"  {label:42s} off=0x{off:x} : {cstr(mm, off)!r}")

    # ---- 24B156 counterpart of tcp_rack_output ----
    label, stroff = XREF_24B156
    str_va = off2va(segs_old, stroff)
    print(f"\n== 24B156 xref to {label} (va 0x{str_va:x}) ==")
    hits = find_add_sites(old, segs_old, str_va & 0xFFF)
    conf = [h for h in hits if confirm_adrp(old, segs_old, h, str_va)]
    print(f"  add-hits={len(hits)} confirmed={len(conf)}")
    for h in conf:
        print(f"  site va=0x{off2va(segs_old, h):x}")
    for h in conf[:4]:
        fs = func_start(old, segs_old, off2va(segs_old, h))
        dump_window(old, segs_old, fs, 0x200, md,
                    f"24B156 {label} fn @0x{off2va(segs_old, fs):x} (site 0x{off2va(segs_old, h):x})")

    # ---- 24C69 full function bounds for the RACK site ----
    site_va = 0xfffffff00a615810
    fs = func_start(new, segs_new, site_va)
    dump_window(new, segs_new, fs, 0x240, md, f"24C69 tcp_rack fn @0x{off2va(segs_new, fs):x}")

    for mm, f in ((old, old_f), (new, new_f)):
        mm.close()
        f.close()
    print("\ndone")


if __name__ == "__main__":
    main()
