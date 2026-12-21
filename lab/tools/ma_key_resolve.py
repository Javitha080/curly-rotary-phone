#!/usr/bin/env python3
"""Resolve __DATA_CONST.__const slot loads in mobileactivationd to CFStrings/blocks.

Scans an annotated disassembly (adrp/add/ldr pattern) and decodes every slot
load that lands in __DATA_CONST. This is what turns `ldr x2, [x8]` into an
actual option/record key name.
"""
import re
import struct
import sys
import bisect
import pathlib

import lief

BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
RAW = pathlib.Path(BIN).read_bytes()

SEGS = ((0x100000000, 0x0, 0x3d0000),
        (0x1003d0000, 0x3d0000, 0x2c000),
        (0x1003fc000, 0x3fc000, 0x8000))


def va2off(va):
    for vm, off, sz in SEGS:
        if vm <= va < vm + sz:
            return off + (va - vm)
    return None


def cstr_at(off, maxlen=200):
    e = RAW.find(b'\x00', off)
    return RAW[off:e][:maxlen].decode('utf-8', 'replace')


class Symtab:
    def __init__(self):
        ncmds = struct.unpack_from('<I', RAW, 16)[0]
        off, symtab = 32, None
        for _ in range(ncmds):
            cmd, sz = struct.unpack_from('<II', RAW, off)
            if cmd == 2:
                symtab = struct.unpack_from('<IIII', RAW, off + 8)
            off += sz
        symoff, nsyms, stroff, _ = symtab
        self.syms = []
        for i in range(nsyms):
            strx, nt, ns, nd, nv = struct.unpack_from('<IBBHQ', RAW, symoff + i * 16)
            if nv == 0:
                continue
            e = RAW.find(b'\x00', stroff + strx)
            self.syms.append((nv, RAW[stroff + strx:e].decode('utf-8', 'replace')))
        self.syms.sort()
        self.addrs = [a for a, _ in self.syms]

    def near(self, va):
        i = bisect.bisect_right(self.addrs, va) - 1
        if i >= 0 and va - self.syms[i][0] < 0x40:
            return self.syms[i]
        return (0, '')


_B = lief.parse(BIN)
REL = {r.address: r.target for r in _B.relocations}
SYM = Symtab()


def decode_slot(slot):
    tgt = REL.get(slot)
    if tgt is None:
        return None, 'no-reloc'
    o = va2off(tgt)
    if o is None:
        return tgt, 'unmapped'
    q = struct.unpack_from('<QQQQ', RAW, o)
    if q[1] == 0x7c8:
        c = q[2] & 0x7FFFFFFFFFF
        try:
            s = cstr_at(c)
        except Exception:
            s = '<bad>'
        return tgt, f'CFSTR len={q[3]} {s!r}'
    c = q[2] & 0x7FFFFFFFFFF
    if 0x4000 <= c < 0x3d0000:
        addr = 0x100000000 + c
        sa, sn = SYM.near(addr)
        return tgt, f'BLOCK invoke={addr:#x} {sn}'
    return tgt, 'obj ' + ' '.join(hex(x) for x in q)


RE_LINE = re.compile(r'^(0x[0-9a-f]+):\s+(\S+)\s*(.*)$')


def scan(path):
    pages = {}
    rows = []
    for line in pathlib.Path(path).read_text(encoding='utf-8').splitlines():
        m = RE_LINE.match(line.strip())
        if not m:
            continue
        addr = int(m.group(1), 16)
        op = m.group(2)
        args = m.group(3).split(';')[0].strip()
        if op == 'adrp':
            mm = re.match(r'(x\d+), #(0x[0-9a-f]+)', args)
            if mm:
                pages[mm.group(1)] = [int(mm.group(2), 16), 0]
        elif op == 'add':
            mm = re.match(r'(x\d+), (x\d+), #(0x[0-9a-f]+)', args)
            if mm and mm.group(2) in pages:
                pages[mm.group(1)] = [pages[mm.group(2)][0],
                                      pages[mm.group(2)][1] + int(mm.group(3), 16)]
        elif op == 'ldr':
            mm = re.match(r'(x\d+), \[(x\d+)(?:, #(0x[0-9a-f]+))?\]', args)
            if mm and mm.group(2) in pages:
                base = pages[mm.group(2)]
                slot = base[0] + base[1] + (int(mm.group(3), 16) if mm.group(3) else 0)
                if 0x1003d0000 <= slot < 0x1003fc000:
                    tgt, desc = decode_slot(slot)
                    rows.append((addr, slot, tgt, desc))
    last = None
    for a, s, t, d in rows:
        if (s, d) == last:
            continue
        last = (s, d)
        print(f'{a:#010x}  slot {s:#010x} -> '
              f'{(t if t is None else hex(t))}  {d}')


if __name__ == '__main__':
    if len(sys.argv) > 1:
        for p in sys.argv[1:]:
            print(f'===== {p} =====')
            scan(p)
    else:
        print('usage: ma_key_resolve.py <asm-file> [...]')
