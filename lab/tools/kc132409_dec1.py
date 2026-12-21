"""kc132409_dec1: localize the vnode link-lock UAF fix in OUR kernels.

1. enumerate every cstring containing 'vnode_link' in both builds (what
   link-lock asserts/strings exist on each side).
2. 24C69: string VA of 'vnode_link_lock_suspended' -> full __TEXT_EXEC
   adrp/add xref scan -> assert site -> dump window (the fixed lock).
3. 24B156: xref scan on the matching pre-existing link-lock string ->
   dump window (the vulnerable lock, no suspended check).

Kernel KCs have no ObjC/cfstrings; annotate adrp/add -> cstring VA and
bl -> raw target. Function bounds are heuristic windows (no symtab).

Evidence: lab/logs/kc132409_dec1.txt
"""
import mmap
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM, CS_OP_MEM

OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")
NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")


def segments(data: bytes) -> list[tuple[str, int, int, int, int]]:
    ncmds = struct.unpack_from("<I", data, 16)[0]
    off = 32
    segs = []
    for _ in range(ncmds):
        cmd, cmdsz = struct.unpack_from("<II", data, off)
        if cmd == 0x19:
            name = data[off + 8:off + 24].split(b"\0")[0].decode()
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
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


def find_strings(data: bytes, needle: bytes) -> list[int]:
    out, p = [], 0
    while True:
        p = data.find(needle, p)
        if p < 0:
            break
        out.append(p)
        p += 1
    return out


def cstr_at(data: bytes, off: int, n: int = 90) -> str:
    end = data.find(b"\0", off, off + n)
    return data[off:end if end >= 0 else off + n].decode("latin1")


def xrefs(text: bytes, text_va: int, want_va: int, md) -> list[int]:
    """adrp/add/ldr sites whose computed address == want_va."""
    sites, pend = [], {}
    for insn in md.disasm(text, text_va):
        if insn.mnemonic == "adrp":
            for op in insn.operands:
                if op.type == CS_OP_IMM:
                    pend[insn.reg_name(insn.operands[0].reg)] = op.imm
        elif insn.mnemonic == "add" and len(insn.operands) >= 3:
            dst = insn.reg_name(insn.operands[0].reg)
            src = insn.reg_name(insn.operands[1].reg)
            if src in pend and insn.operands[2].type == CS_OP_IMM:
                va = pend[src] + insn.operands[2].imm
                if va == want_va:
                    sites.append(insn.address)
                pend[dst] = va
        elif insn.mnemonic == "ldr" and insn.operands[1].type == CS_OP_MEM:
            try:
                mem = insn.operands[1].mem
                base = insn.reg_name(mem.base)
                if base in pend and pend[base] + mem.disp == want_va:
                    sites.append(insn.address)
            except (AttributeError, IndexError):
                pass
    return sites


def dump_window(data: bytes, segs, center: int, before: int, after: int, md, title: str) -> None:
    start = max(center - before, 0)
    print(f"\n== {title} == window 0x{start:x}-0x{center + after:x}")
    pend = {}
    for insn in md.disasm(data[va2off(segs, start):va2off(segs, center + after)], start):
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
                        s = cstr_at(data, o)
                        if s.isprintable() and len(s) >= 4:
                            extra = f'  ; str "{s}"'
                    pend[dst] = va
            elif insn.mnemonic in ("bl", "b"):
                for op in insn.operands:
                    if op.type == CS_OP_IMM:
                        extra = f"  ; -> 0x{op.imm:x}"
        mark = " <<<" if insn.address == center else ""
        safe = extra.encode("cp1252", "replace").decode("cp1252")
        print(f"  0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{safe}{mark}")


def main() -> None:
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    md.skipdata = True

    old = OLD.read_bytes()
    new = NEW.read_bytes()
    segs_old = segments(old)
    segs_new = segments(new)
    print("24B156 segments:", [(n, hex(v), hex(f)) for n, v, _, f, _ in segs_old])
    print("24C69 segments:", [(n, hex(v), hex(f)) for n, v, _, f, _ in segs_new])

    # 1) all vnode_link strings both sides
    print("\n== 'vnode_link' cstrings ==")
    for label, data, segs in (("24B156", old, segs_old), ("24C69", new, segs_new)):
        for off in find_strings(data, b"vnode_link"):
            va = off2va(segs, off)
            print(f"  {label} off=0x{off:x} va={hex(va) if va else '?'} : {cstr_at(data, off)!r}")

    # 2) 24C69 assert string xref
    print("\n== 24C69: xref to 'vnode_link_lock_suspended' ==")
    needle = b"vnode_link_lock_suspended"
    noff = new.find(needle)
    nva = off2va(segs_new, noff)
    print(f"  string va 0x{nva:x}")
    text_new = next(s for s in segs_new if s[0] == "__TEXT_EXEC")
    sites = xrefs(new[text_new[3]:text_new[3] + text_new[4]], text_new[1], nva, md)
    print(f"  sites: {[hex(s) for s in sites]}")
    for s in sites[:2]:
        dump_window(new, segs_new, s, 0x180, 0x80, md, f"24C69 assert site 0x{s:x}")

    # 3) 24B156: pick a pre-existing link-lock string to find the old function
    print("\n== 24B156: xref candidates ==")
    cands = [cstr_at(old, o) for o in find_strings(old, b"vnode_link")]
    # prefer an assert-looking string (no spaces? has 'lock'?)
    pick = None
    for c in cands:
        if "lock" in c and len(c) < 60:
            pick = c
            break
    if pick is None and cands:
        pick = cands[0]
    print(f"  pick: {pick!r}")
    if pick:
        ooff = old.find(pick.encode())
        ova = off2va(segs_old, ooff)
        print(f"  string va 0x{ova:x}")
        text_old = next(s for s in segs_old if s[0] == "__TEXT_EXEC")
        osites = xrefs(old[text_old[3]:text_old[3] + text_old[4]], text_old[1], ova, md)
        print(f"  sites: {[hex(s) for s in osites]}")
        for s in osites[:3]:
            dump_window(old, segs_old, s, 0x180, 0x80, md, f"24B156 site 0x{s:x}")

    print("\ndone")


if __name__ == "__main__":
    main()
