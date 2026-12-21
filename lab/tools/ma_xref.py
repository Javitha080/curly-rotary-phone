#!/usr/bin/env python3
"""Tiny ARM64 xref scanner for mobileactivationd.

--callers TARGET : list direct `bl` sites calling TARGET
--str TEXT       : find a C string and list adrp/add references to it
--around ADDR    : dump disassembly window around an address
"""
import re
import struct
import sys
import bisect
import pathlib

import lief
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_IMM, ARM64_OP_MEM, ARM64_OP_REG

BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
RAW = pathlib.Path(BIN).read_bytes()
TEXT_VA, TEXT_OFF, TEXT_SZ = 0x100000000, 0, 0x3d0000
CODE = RAW[TEXT_OFF:TEXT_OFF + TEXT_SZ]

MD = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
MD.detail = True
MD.skipdata = True


def syms():
    ncmds = struct.unpack_from('<I', RAW, 16)[0]
    off, symtab = 32, None
    for _ in range(ncmds):
        cmd, sz = struct.unpack_from('<II', RAW, off)
        if cmd == 2:
            symtab = struct.unpack_from('<IIII', RAW, off + 8)
        off += sz
    symoff, nsyms, stroff, _ = symtab
    out = []
    for i in range(nsyms):
        strx, nt, ns, nd, nv = struct.unpack_from('<IBBHQ', RAW, symoff + i * 16)
        if nv == 0:
            continue
        e = RAW.find(b'\x00', stroff + strx)
        out.append((nv, RAW[stroff + strx:e].decode('utf-8', 'replace')))
    out.sort()
    return out


SYMS = syms()
SYM_ADDRS = [a for a, _ in SYMS]


def nearest(va):
    i = bisect.bisect_right(SYM_ADDRS, va) - 1
    if i >= 0:
        return SYMS[i]
    return (0, '')


def callers(target):
    hits = []
    for ins in MD.disasm(CODE, TEXT_VA):
        if ins.mnemonic != 'bl':
            continue
        op = ins.operands[0]
        if op.type == ARM64_OP_IMM and op.imm == target:
            hits.append(ins.address)
    return hits


def find_str(text):
    b = text.encode()
    idx = RAW.find(b)
    if idx < 0:
        return None
    return TEXT_VA + idx if idx < TEXT_SZ else idx


SEGS = ((0x100000000, 0x0, 0x3d0000),
        (0x1003d0000, 0x3d0000, 0x2c000),
        (0x1003fc000, 0x3fc000, 0x8000))


def va2off(va):
    for vm, off, sz in SEGS:
        if vm <= va < vm + sz:
            return off + (va - vm)
    return None


def str_refs(target_va):
    hits = []
    regs = {}
    for ins in MD.disasm(CODE, TEXT_VA):
        if ins.mnemonic == '.byte':
            continue
        m = ins.mnemonic
        ops = ins.operands
        if m == 'adrp' and len(ops) == 2 and ops[0].type == ARM64_OP_REG:
            regs[ins.reg_name(ops[0].reg)] = ops[1].imm
            continue
        if m == 'add' and len(ops) == 3 and ops[0].type == ARM64_OP_REG \
                and ops[1].type == ARM64_OP_REG and ops[2].type == ARM64_OP_IMM:
            base = regs.get(ins.reg_name(ops[1].reg))
            if base is not None:
                regs[ins.reg_name(ops[0].reg)] = base + ops[2].imm
                if base + ops[2].imm == target_va:
                    hits.append(ins.address)
            continue
        if m == 'ldr' and len(ops) == 2 and ops[0].type == ARM64_OP_REG \
                and ops[1].type == ARM64_OP_MEM:
            mem = ops[1].mem
            base = regs.get(ins.reg_name(mem.base))
            if base is not None:
                slot = base + mem.disp
                if slot == target_va:
                    hits.append(ins.address)
                o = va2off(slot)
                if o is not None and 0 <= o < len(RAW) - 8:
                    q = struct.unpack_from('<Q', RAW, o)[0] & 0x7FFFFFFFFFF
                    if q == target_va - TEXT_VA or 0x100000000 + q == target_va:
                        hits.append(ins.address)
        # forget registers written by other instructions
        for op in ops:
            if op.type == ARM64_OP_REG and op.access & 2:  # write
                regs.pop(ins.reg_name(op.reg), None)
    return hits


def around(addr, n=40):
    start = addr - (n // 2) * 4
    code = RAW[start - TEXT_VA:start - TEXT_VA + n * 4]
    for ins in MD.disasm(code, start):
        sa, sn = nearest(ins.address)
        tag = f'  ; {sn}+{ins.address-sa:#x}' if sn else ''
        print(f'{ins.address:#010x}: {ins.mnemonic:<8} {ins.op_str}{tag}')


if __name__ == '__main__':
    if len(sys.argv) < 3:
        print(__doc__)
        raise SystemExit(1)
    mode, arg = sys.argv[1], sys.argv[2]
    if mode == '--callers':
        for a in callers(int(arg, 0)):
            sa, sn = nearest(a)
            print(f'{a:#010x}  in {sn}+{a-sa:#x}')
    elif mode == '--str':
        va = find_str(arg)
        print('string va', hex(va) if va else None)
        if va:
            for a in str_refs(va):
                sa, sn = nearest(a)
                print(f'{a:#010x}  in {sn}+{a-sa:#x}')
    elif mode == '--around':
        around(int(arg, 0), int(sys.argv[3]) if len(sys.argv) > 3 else 40)
    elif mode == '--reloc':
        target = int(arg, 0)
        b = lief.parse(BIN)
        for r in b.relocations:
            if r.target == target:
                print(f'slot {r.address:#010x} -> {target:#x}')
                o = va2off(r.address)
                if o is not None:
                    print('  bytes:', RAW[o:o + 64].hex())
