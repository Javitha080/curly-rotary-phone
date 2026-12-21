#!/usr/bin/env python3
"""Segment-aware string xref for mobileactivationd: find code refs to
Hactivation short-circuit strings regardless of which segment they live in."""
import re
import struct
import sys

import lief
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from capstone.arm64 import ARM64_OP_IMM, ARM64_OP_MEM, ARM64_OP_REG

BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
RAW = open(BIN, 'rb').read()

# --- macho segment map (fileoff -> (va, size)) ---
ncmds = struct.unpack_from('<I', RAW, 16)[0]
off = 32
SEGMENTS = []
for _ in range(ncmds):
    cmd, sz = struct.unpack_from('<II', RAW, off)
    if cmd == 0x19:  # LC_SEGMENT_64
        segname = RAW[off + 8:off + 24].split(b'\x00')[0].decode()
        vmaddr, vmsize, fileoff, filesize = struct.unpack_from('<QQQQ', RAW, off + 24)
        SEGMENTS.append((segname, vmaddr, vmsize, fileoff, filesize))
    off += sz

TEXT_VA, TEXT_OFF, TEXT_SZ = 0x100000000, 0, 0x3d0000
CODE = RAW[TEXT_OFF:TEXT_OFF + TEXT_SZ]


def off2va(fileoff):
    for name, vm, vs, fo, fs in SEGMENTS:
        if fo <= fileoff < fo + fs:
            return vm + (fileoff - fo), name
    return None, None


def va2off(va):
    for name, vm, vs, fo, fs in SEGMENTS:
        if vm <= va < vm + vs and va - vm < fs:
            return fo + (va - vm)
    return None


MD = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
MD.detail = True
MD.skipdata = True


def syms():
    ncmds = struct.unpack_from('<I', RAW, 16)[0]
    o, symtab = 32, None
    for _ in range(ncmds):
        cmd, sz = struct.unpack_from('<II', RAW, o)
        if cmd == 2:
            symtab = struct.unpack_from('<IIII', RAW, o + 8)
        o += sz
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
import bisect


def nearest(va):
    i = bisect.bisect_right(SYM_ADDRS, va) - 1
    if i >= 0:
        return SYMS[i]
    return (0, '')


def str_refs(target_va):
    """linear scan of __TEXT for adrp/add/ldr chains landing on target_va"""
    hits = []
    regs = {}
    for ins in MD.disasm(CODE, TEXT_VA):
        if ins.mnemonic == '.byte':
            continue
        m, ops = ins.mnemonic, ins.operands
        if m == 'adrp' and len(ops) == 2 and ops[0].type == ARM64_OP_REG:
            regs[ins.reg_name(ops[0].reg)] = ops[1].imm
            continue
        if m == 'add' and len(ops) == 3 and ops[0].type == ARM64_OP_REG \
                and ops[1].type == ARM64_OP_REG and ops[2].type == ARM64_OP_IMM:
            base = regs.get(ins.reg_name(ops[1].reg))
            if base is not None:
                val = base + ops[2].imm
                regs[ins.reg_name(ops[0].reg)] = val
                if val == target_va:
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
                    if q == target_va or 0x100000000 + q == target_va:
                        hits.append(ins.address)
        for op in ops:
            if op.type == ARM64_OP_REG and op.access & 2:
                regs.pop(ins.reg_name(op.reg), None)
    return hits


def around(addr, n=60):
    start = addr - (n // 3) * 4
    code = RAW[start - TEXT_VA:start - TEXT_VA + n * 4]
    for ins in MD.disasm(code, start):
        sa, sn = nearest(ins.address)
        tag = f'  ; {sn}+{ins.address-sa:#x}' if sn else ''
        print(f'{ins.address:#010x}: {ins.mnemonic:<8} {ins.op_str}{tag}')


NEEDLES = [
    'Hactivation is enabled, short circuiting activation state to Activated.',
    'HactivationEnabled',
    'DisableHactivation',
    'disable-hactivation-ma',
]

if __name__ == '__main__':
    mode = sys.argv[1] if len(sys.argv) > 1 else 'xref'
    for needle in NEEDLES:
        b = needle.encode()
        idx = RAW.find(b)
        if idx < 0:
            print(f'--- {needle!r}: NOT FOUND')
            continue
        va, seg = off2va(idx)
        print(f'--- {needle!r} fileoff={idx:#x} va={va and hex(va)} seg={seg}')
        if mode == 'xref' and va is not None:
            for a in str_refs(va):
                sa, sn = nearest(a)
                print(f'    {a:#010x}  in {sn}+{a-sa:#x}')
    if mode == 'around' and len(sys.argv) > 2:
        around(int(sys.argv[2], 0), int(sys.argv[3]) if len(sys.argv) > 3 else 60)
