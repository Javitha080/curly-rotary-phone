"""Resolve should_hactivate implementor + exact hactivation string xrefs
in mobileactivationd AND lockdownd."""
import struct, os
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

MD = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec"
BINARIES = {
    'mobileactivationd': os.path.join(MD, 'mobileactivationd'),
    'lockdownd': os.path.join(MD, 'lockdownd'),
}

def load(p):
    d = open(p, 'rb').read()
    magic, = struct.unpack_from('<I', d, 0)
    assert magic == 0xFEEDFACF, hex(magic)
    ncmds, = struct.unpack_from('<I', d, 16)
    segs = []
    symoff = nsyms = stroff = strsize = None
    off = 32
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from('<II', d, off)
        if cmd == 0x19:
            name = d[off+8:off+24].split(b'\0')[0].decode()
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from('<QQQQ', d, off+24)
            segs.append((name, vmaddr, vmsize, fileoff, filesize))
        elif cmd == 0x2:
            symoff, nsyms, stroff, strsize = struct.unpack_from('<IIII', d, off+8)
        off += cmdsize
    syms = []
    if symoff:
        for i in range(nsyms):
            so = symoff + i*16
            n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from('<IBBhQ', d, so)
            if n_strx == 0 or stroff+n_strx >= len(d):
                continue
            end = d.find(b'\0', stroff+n_strx)
            nm = d[stroff+n_strx:end].decode(errors='replace')
            syms.append((nm, n_value))
    return d, segs, syms

def find_str(d, segs, needle):
    hits = []
    start = 0
    b = needle.encode() if isinstance(needle, str) else needle
    while True:
        i = d.find(b, start)
        if i < 0: break
        for name, vmaddr, vmsize, fileoff, filesize in segs:
            if fileoff <= i < fileoff+filesize:
                hits.append(vmaddr + (i-fileoff))
                break
        start = i+1
    return hits

def adrp_target(ip, w):
    if (w & 0x9F000000) != 0x90000000:
        return None
    immlo = (w >> 29) & 0x3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    return (ip & ~0xFFF) + (imm << 12)

def xrefs_to(d, segs, va, md):
    hits = []
    for name, vmaddr, vmsize, fileoff, filesize in segs:
        if not name.startswith('__TEXT'):
            continue
        region = d[fileoff:fileoff+filesize]
        for o in range(0, len(region)-36, 4):
            w = struct.unpack_from('<I', region, o)[0]
            t = adrp_target(vmaddr+o, w)
            if t is None:
                continue
            for k in range(1, 9):
                o2 = o+4*k
                if o2+4 > len(region):
                    break
                w2 = struct.unpack_from('<I', region, o2)[0]
                if (w2 & 0xFFC00000) == 0x91000000:
                    ea = t + ((w2 >> 10) & 0xFFF)
                    if ea == va:
                        hits.append(vmaddr+o)
                        break
    return hits

md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

# ---- mobileactivationd ----
d, segs, syms = load(BINARIES['mobileactivationd'])
print("== mobileactivationd: exact string locations ==")
needles = [
    'Hactivation is enabled, short circuiting',
    'hactivationEnabled',
    'should_hactivate',
    'hactivate',
]
loc = {}
for n in needles:
    hs = find_str(d, segs, n)
    print(f"  {n!r}: {[hex(h) for h in hs]}")
    loc[n] = hs

# xrefs to the short-circuit log string (full VA)
for h in loc['Hactivation is enabled, short circuiting']:
    xr = xrefs_to(d, segs, h, md)
    print(f"\n  xrefs to log-string {hex(h)}: {[hex(x) for x in xr]}")
    for ip in xr:
        fo = None
        for name, vmaddr, vmsize, fileoff, filesize in segs:
            if vmaddr <= ip < vmaddr+vmsize:
                fo = fileoff + (ip-vmaddr)
                break
        seq = []
        for insn in md.disasm(d[fo:fo+48], ip):
            seq.append(f"{insn.mnemonic} {insn.op_str}")
        print(f"    {hex(ip)} :: " + " ; ".join(seq))

# symbols containing 'hactivate'
print("\n== symbols with 'hactivate' ==")
for nm, va in syms:
    if 'hactivate' in nm.lower():
        print(f"  {nm} @ {hex(va)}")

# ---- lockdownd ----
print("\n== lockdownd ==")
d2, segs2, syms2 = load(BINARIES['lockdownd'])
for n in ['allow-hactivation', 'DisableHactivation', 'hactivation', 'hactivate']:
    hs = find_str(d2, segs2, n)
    print(f"  {n!r}: {[hex(h) for h in hs]}")
    for h in hs[:4]:
        # only exact-ish: for short needles print xrefs too
        if len(n) > 8:
            xr = xrefs_to(d2, segs2, h, md)
            print(f"    xrefs to {hex(h)}: {[hex(x) for x in xr][:8]}")
for nm, va in syms2:
    if 'hactivate' in nm.lower():
        print(f"  sym {nm} @ {hex(va)}")
