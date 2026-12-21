#!/usr/bin/env python3
"""Map mobileactivationd option keys -> __DATA slot -> code xrefs.

Channel for the verifier work: every activation Option the daemon reads is a
CFString constant; the CFString object lives in __DATA and is loaded through a
relocated pointer slot. lief gives slot->object; this script decodes the object
back to its string and then finds every adrp/ldr in __text that loads the slot.
"""
import bisect
import pathlib
import re
import struct
import sys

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


def cstr_at(off, maxlen=300):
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

    def containing(self, va):
        i = bisect.bisect_right(self.addrs, va) - 1
        if i < 0:
            return None, 0
        a, n = self.syms[i]
        return n, va - a


def decode_cfstr(tgt_va):
    o = va2off(tgt_va)
    if o is None:
        return None
    q = struct.unpack_from('<QQQQ', RAW, o)
    if q[1] != 0x7c8:
        return None
    return cstr_at(q[2] & 0x7FFFFFFFFFF), q[3]


B = lief.parse(BIN)
REL = {r.address: r.target for r in B.relocations}
SYM = Symtab()

WANT = ['SkipCertificateValidation', 'UseQACertificates', 'UseFactoryCertificates',
        'SkipUCRTValidation', 'UseEnhancedValidationWithVersionCheck',
        'UseEnhancedValidation', 'SkipNetworkRequest', 'UseCommittedDAK',
        'UseRKSigningInterface', 'SkipActivationRandomnessCheck', 'UseCommittedUIK',
        'SkipActivationRandomness', 'UseTestCertificates', 'SkipServerCommunication',
        'UseProductionCertificates', 'AllowFactoryActivation', 'Hactivation',
        'SkipTokenValidation', 'SkipIMEICheck', 'SkipSerialCheck', 'UseRKSigning',
        'SkipVersionCheck', 'UseRecert']

slots = {}   # slot -> (string, cfstring_va)
for slot, tgt in REL.items():
    d = decode_cfstr(tgt)
    if not d:
        continue
    s, ln = d
    if s in WANT:
        slots[slot] = (s, tgt)

print('== resolved option slots ==')
for slot in sorted(slots):
    s, tgt = slots[slot]
    print(f'  slot {slot:#010x} -> CFString {tgt:#010x} {s!r}')

if not slots:
    print('NO SLOTS: checking raw strings instead')
    for m in re.finditer(rb'[ -~]{4,}\x00', RAW):
        s = m.group()[:-1].decode('utf-8', 'replace')
        if s in WANT:
            print(f'  str {0x100000000 + m.start():#010x} {s!r}')

slotset = set(slots)


def dec_adrp(w, pc):
    immlo = (w >> 29) & 3
    immhi = (w >> 5) & 0x7ffff
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= 1 << 21
    return (pc & ~0xfff) + (imm << 12)


hits = {}   # slot -> list of (pc, kind)
pending = {}  # reg -> (pagebase, pc)
for off in range(0, 0x3fc000, 4):
    w = struct.unpack_from('<I', RAW, off)[0]
    pc = 0x100000000 + off
    if (w & 0x9f000000) == 0x90000000:
        rd = w & 31
        pending[rd] = (dec_adrp(w, pc), pc)
        continue
    if (w & 0xffc00000) == 0x91000000:
        rd = w & 31
        rn = (w >> 5) & 31
        if rn in pending:
            imm12 = (w >> 10) & 0xfff
            sh = (w >> 22) & 1
            pending[rd] = (pending[rn][0] + (imm12 << (12 if sh else 0)), pc)
        continue
    op = w & 0xffc00000
    if op in (0xf9400000, 0xf9000000, 0xb9400000, 0xb9000000):
        rn = (w >> 5) & 31
        if rn in pending:
            is64 = op in (0xf9400000, 0xf9000000)
            t = pending[rn][0] + ((w >> 10) & 0xfff) * (8 if is64 else 4)
            if t in slotset:
                kind = 'ldr' if op in (0xf9400000, 0xb9400000) else 'str'
                hits.setdefault(t, []).append((pc, kind))

print(f'\n== code xrefs to option slots ({len(hits)} slots referenced) ==')
for slot in sorted(hits):
    s, _ = slots[slot]
    print(f'\n[{s}] slot {slot:#x}')
    for pc, kind in hits[slot]:
        fn, delta = SYM.containing(pc)
        print(f'  {pc:#010x} {kind}  {fn}+{delta:#x}' if fn else f'  {pc:#010x} {kind}  <no sym>')
