"""lockdown_record_xref.py: find adrp+add/ldr refs to slots 0x1003d1618
(ActivationRecord), 0x1003d1620 (LockdownActivationRecord), 0x1003d1628
(certify-me), plus callers of _load_and_validate_activation_record (0x1002efdd8)
and _handle_deactivate (0x1002fc178).
"""
import pathlib
import struct

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM, CS_OP_IMM

BIN = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
TEXT_VA = 0x100000000
data = pathlib.Path(BIN).read_bytes()

ncmds = struct.unpack_from("<I", data, 16)[0]
off = 32
segments = []
symtab = None
for _ in range(ncmds):
    cmd, cmdsz = struct.unpack_from("<II", data, off)
    if cmd == 0x19:
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", data, off + 24)
        segments.append((vmaddr, vmsize, fileoff, filesize))
    elif cmd == 0x2:
        symtab = struct.unpack_from("<IIII", data, off + 8)
    off += cmdsz


def va2off(va):
    for vmaddr, vmsize, fileoff, filesize in segments:
        if vmaddr <= va < vmaddr + filesize:
            return fileoff + (va - vmaddr)
    return None


symoff, nsyms, stroff, _ = symtab
syms = []
for i in range(nsyms):
    so, sc, ti, si, d = struct.unpack_from("<IBBHQ", data, symoff + i * 16)
    if d:
        name = data[stroff + so:stroff + so + 200].split(b"\0")[0].decode("latin1")
        syms.append((d, name))
syms.sort()


def lookup(va):
    best = None
    for d, n in syms:
        if d <= va:
            best = (d, n)
        else:
            break
    return best


SLOTS = {
    0x1003D1618: "ActivationRecord",
    0x1003D1620: "LockdownActivationRecord",
    0x1003D1628: "certify-me",
}
FUNCS = {
    0x1002EFDD8: "_load_and_validate_activation_record",
    0x1002FC178: "_handle_deactivate",
    0x1002F401C: "_dealwith_activation",
}

print("== slot refs (adrp+add / ldr) ==")
pend = {}
for off4 in range(0, 0x3d0000, 4):
    w = struct.unpack_from("<I", data, off4)[0]
    pc = TEXT_VA + off4
    if (w & 0x9F000000) == 0x90000000:
        rd = w & 31
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= 1 << 21
        pend[rd] = (pc & ~0xFFF) + (imm << 12)
        continue
    if (w & 0xFFC00000) == 0x91000000:
        rd = w & 31
        rn = (w >> 5) & 31
        if rn in pend:
            imm12 = (w >> 10) & 0xFFF
            sh = (w >> 22) & 1
            va = pend[rn] + (imm12 << (12 if sh else 0))
            if va in SLOTS:
                lk = lookup(pc)
                print(f"  0x{pc:x}: add -> {SLOTS[va]}  in {lk[1] if lk else '?'}"
                      f"{'' if not lk or lk[0] == pc else '+' + hex(pc - lk[0])}")
            pend[rd] = pend[rn]
        continue
    if (w & 0xFFC00000) == 0xF9400000:
        rn = (w >> 5) & 31
        if rn in pend:
            va = pend[rn] + (((w >> 10) & 0xFFF) * 8)
            if va in SLOTS:
                lk = lookup(pc)
                print(f"  0x{pc:x}: ldr -> {SLOTS[va]}  in {lk[1] if lk else '?'}"
                      f"{'' if not lk or lk[0] == pc else '+' + hex(pc - lk[0])}")

print("\n== bl callers ==")
for off4 in range(0, 0x3d0000, 4):
    w = struct.unpack_from("<I", data, off4)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000:
            imm -= 0x4000000
        pc = TEXT_VA + off4
        tgt = pc + imm * 4
        if tgt in FUNCS:
            lk = lookup(pc)
            print(f"  0x{pc:x}: bl {FUNCS[tgt]}  in {lk[1] if lk else '?'}"
                  f"{'' if not lk or lk[0] == pc else '+' + hex(pc - lk[0])}")
