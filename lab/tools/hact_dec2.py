"""Proper Mach-O parse: segment map, symtab lookup for _use_hactivation,
cfstring xrefs to the hactivation strings."""
import struct, sys
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

P = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
d = open(P, 'rb').read()

# --- Mach-O 64 header ---
magic, cputype, cpusub, filetype, ncmds, sizeofcmds, flags, res = struct.unpack_from('<IiiIIIII', d, 0)
assert magic in (0xFEEDFACF, 0xCFFAEDFE), hex(magic)
if magic == 0xCFFAEDFE:
    print("big-endian? unexpected"); sys.exit(1)

segs = []      # (name, vmaddr, vmsize, fileoff, filesize)
symoff = nsyms = stroff = strsize = None
off = 32
for _ in range(ncmds):
    cmd, cmdsize = struct.unpack_from('<II', d, off)
    if cmd in (0x19, 0x1):  # LC_SEGMENT_64 / LC_SEGMENT
        name = d[off+8:off+24].split(b'\0')[0].decode()
        if cmd == 0x19:
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from('<QQQQ', d, off+24)
            segs.append((name, vmaddr, vmsize, fileoff, filesize))
    elif cmd == 0x2:  # LC_SYMTAB
        symoff, nsyms, stroff, strsize = struct.unpack_from('<IIII', d, off+8)
    off += cmdsize

def va2off(va):
    for name, vmaddr, vmsize, fileoff, filesize in segs:
        if vmaddr <= va < vmaddr + vmsize:
            delta = va - vmaddr
            if delta < filesize:
                return fileoff + delta
            return None
    return None

def off2va(o):
    for name, vmaddr, vmsize, fileoff, filesize in segs:
        if fileoff <= o < fileoff + filesize:
            return vmaddr + (o - fileoff)
    return None

print("segments:")
for s in segs:
    print("  ", s)

# --- symtab ---
if symoff:
    names = {}
    for i in range(nsyms):
        so = symoff + i*16
        n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from('<IBBhQ', d, so)
        if n_strx == 0 or stroff + n_strx >= len(d):
            continue
        end = d.find(b'\0', stroff+n_strx)
        nm = d[stroff+n_strx:end].decode(errors='replace')
        names[nm] = n_value
    print(f"\nsyms: {len(names)}")
    for want in ('_use_hactivation', '__use_hactivation', '_hactivationEnabled',
                 '_set_hactivation', '_handle_activate', '_get_activation_state'):
        for nm, va in names.items():
            if want in nm:
                print(f"  {nm:60s} {hex(va)}")

# --- cfstring scan with correct VA mapping ---
TARGETS = {
    0x1003b8b8f: 'hactivation-short-circuit-log',
    0x1003b724b: 'allow-hactivation',
    0x1003be0bf: 'DisableHactivation',
    0x1003becf1: 'hactivationEnabled(key)',
    0x1003b718f: 'hactivateoff',
}
cfstrings = {}  # cfstring_va -> target name
# scan __cfstring / __DATA for 32-byte records whose ptr field == target
for name, vmaddr, vmsize, fileoff, filesize in segs:
    if 'cfstring' not in name.lower() and name not in ('__DATA_CONST', '__DATA'):
        continue
    region = d[fileoff:fileoff+filesize]
    for o in range(0, len(region)-32, 8):
        ptr = struct.unpack_from('<Q', region, o+16)[0]
        if ptr in TARGETS:
            cfstrings[vmaddr+o] = TARGETS[ptr]

print("\ncfstring objects found:")
for k, v in sorted(cfstrings.items()):
    print(f"  {hex(k)} -> {v}")

# --- ADRP+ADD xrefs to cfstrings ---
def adrp_target(ip, w):
    if (w & 0x9F000000) != 0x90000000:
        return None
    immlo = (w >> 29) & 0x3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    return (ip & ~0xFFF) + (imm << 12)

want = set(cfstrings)
xrefs = []
for name, vmaddr, vmsize, fileoff, filesize in segs:
    if not name.startswith('__TEXT'):
        continue
    region = d[fileoff:fileoff+filesize]
    for o in range(0, len(region)-28, 4):
        w = struct.unpack_from('<I', region, o)[0]
        tgt = adrp_target(vmaddr+o, w)
        if tgt is None:
            continue
        for k in range(1, 7):
            o2 = o+4*k
            if o2+4 > len(region):
                break
            w2 = struct.unpack_from('<I', region, o2)[0]
            if (w2 & 0xFFC00000) == 0x91000000:
                ea = tgt + ((w2 >> 10) & 0xFFF)
                if ea in want:
                    xrefs.append((vmaddr+o, ea))

print("\nxrefs:")
for ip, ea in sorted(set(xrefs)):
    print(f"  {hex(ip)} -> {hex(ea)} ({cfstrings[ea]})")

# dump the function containing each xref (walk back to pacibsp/stp prologue)
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
print("\n== containing function window ==")
seen = set()
for ip, ea in sorted(set(xrefs)):
    fo = va2off(ip)
    if fo is None: continue
    # walk back up to 0x800 for prologue
    start = fo
    for back in range(0, 0x900, 4):
        if fo-back-4 < 0: break
        w = struct.unpack_from('<I', d, fo-back-4)[0]
        if w == 0xD503245F or w == 0xD503237F:  # pacibsp / bti c? use pacibsp
            pass
        # pacibsp = 0xD503237F? actually pacibsp = 0xD503237F is xpaclri... detect stp x29,x30 with pre-index
        if (w & 0xFFC07FFF) == 0xA9807BFD or (w & 0xFFFFE0FF) == 0xA9BF7BFD:
            start = fo-back-4
            break
    key = start
    if key in seen: continue
    seen.add(key)
    fo2 = va2off(ip)
    print(f"\n--- xref at {hex(ip)} in fn starting ~{hex(off2va(start))} ---")
    # print 40 insns before and 60 after the xref
    a = max(start, fo2-0x100)
    b = min(len(d)-4, fo2+0x180)
    cnt = 0
    for insn in md.disasm(d[a:b], off2va(a)):
        mark = "  <<<" if insn.address == ip else ""
        print(f"  {hex(insn.address)}  {insn.mnemonic:8s} {insn.op_str}{mark}")
        cnt += 1
        if insn.address > ip + 0x140:
            break
