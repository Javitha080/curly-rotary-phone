"""kc27_loc4: after-site context of the RACK accounting on both builds.

The 24C69 fix has:
  subs w9, w9, w23 ; b.lo -> log 'bytes_lost smaller than clamped' ; w9=0
The 24B156 side should do a raw subtraction without the guard (underflow).
Dump 0x1c0 bytes AFTER each log-site on both builds and also hunt for the
bytes_lost store (str wX, [reg, #0xb0]) near the site.

Evidence: lab/logs/kc27_loc4.txt
"""
import mmap
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM, CS_OP_MEM

OLD = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\pulled\kernelcache.24B156.bin")
NEW = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\ipsw\kernelcache.24C69.macho")

SITES = [
    ("24B156", OLD, 0xfffffff00a5d8ef0),
    ("24C69", NEW, 0xfffffff00a615810),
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


def cstr(mm, off, n=90):
    end = mm.find(b"\0", off, off + n)
    return bytes(mm[off:end if end >= 0 else off + n]).decode("latin1")


def main():
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = True
    md.skipdata = True

    for side, path, site in SITES:
        f = open(path, "rb")
        mm = mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ)
        segs = segments(mm)
        soff = va2off(segs, site)
        start = soff - 0x40
        start_va = off2va(segs, start)
        print(f"\n== {side} site 0x{site:x}: context -0x40..+0x1c0 ==")
        pend = {}
        for insn in md.disasm(bytes(mm[start:start + 0x200]), start_va):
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
                            s = cstr(mm, o, 70)
                            if s.isprintable() and len(s) >= 4:
                                extra = f'  ; str "{s}"'
                        pend[dst] = va
                elif insn.mnemonic in ("bl", "b"):
                    for op in insn.operands:
                        if op.type == CS_OP_IMM:
                            extra = f"  ; -> 0x{op.imm:x}"
            mark = " <<<" if insn.address == site else ""
            # highlight arithmetic / stores to +0xb0-ish fields
            if insn.mnemonic in ("sub", "subs", "str", "stp") and ("#0xb0" in insn.op_str or "#0xb4" in insn.op_str or "w" in insn.op_str[:3]):
                mark += "  ##"
            safe = extra.encode("cp1252", "replace").decode("cp1252")
            print(f"  0x{insn.address:x}: {insn.mnemonic:8s} {insn.op_str}{safe}{mark}")
        mm.close()
        f.close()
    print("\ndone")


if __name__ == "__main__":
    main()
