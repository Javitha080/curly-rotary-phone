"""Locate + xref the override-URL / hactivation strings in mobileactivationd."""
import re, struct, sys

P = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
d = open(P, 'rb').read()

# Mach-O: find __TEXT/__text vmaddr/fileoff. Assume standard: VA = fileoff + 0x100000000
# (verified previously: file 0x3bcfae == VA 0x1003bcfae)
BASE = 0x100000000

targets = [b'SBOverrideURL', b'CertifySessionOverrideURL', b'BAAOverrideURL',
           b'allow-hactivation', b'DisableHactivation', b'UseReverseProxy',
           b'ManufacturingDataOverride', b'OverrideURL']

found = {}
for t in targets:
    for m in re.finditer(re.escape(t), d):
        va = BASE + m.start()
        found.setdefault(t, []).append(va)
        s = max(0, m.start()-60); e = min(len(d), m.end()+80)
        print(f"{t.decode():30s} VA={hex(va)}  ...{re.sub(rb'[^\x20-\x7e]', b'.', d[s:e]).decode()}...")
    if t not in found:
        print(f"{t.decode():30s} NOT FOUND")

# find ADRP xrefs: ADRP Xd, page ; where page matches target VA page
# ADRP encoding: 1 immlo(2) 10000 immhi(19) Rd(5) -> bits 31=1, 30-29=immlo, 28-24=10000
def adrp_target(ip, w):
    if (w & 0x9F000000) != 0x90000000:
        return None
    immlo = (w >> 29) & 0x3
    immhi = (w >> 5) & 0x7FFFF
    imm = (immhi << 2) | immlo
    if imm & (1 << 20):
        imm -= (1 << 21)
    return (ip & ~0xFFF) + (imm << 12)

def is_add_imm(w):
    return (w & 0xFFC00000) == 0x91000000

def add_imm(w):
    return (w >> 10) & 0xFFF

# scan for ADRP+ADD pairs landing on our string VAs (within 4KB page window)
want = {}
for t, vas in found.items():
    for va in vas:
        want[va] = t.decode()

hits = []
for off in range(0, len(d)-8, 4):
    w = struct.unpack_from('<I', d, off)[0]
    tgt = adrp_target(BASE + off, w)
    if tgt is None:
        continue
    # check next few insns for ADD with imm reaching a target
    for k in range(1, 6):
        off2 = off + 4*k
        if off2 + 4 > len(d):
            break
        w2 = struct.unpack_from('<I', d, off2)[0]
        if is_add_imm(w2):
            ea = tgt + add_imm(w2)
            if ea in want:
                hits.append((BASE + off, want[ea], BASE + off2))

print("\n== ADRP+ADD xrefs ==")
for ip, name, addip in sorted(hits):
    print(f"  adrp@{hex(ip)}  add@{hex(addip)}  -> {name}")

# also: dump _use_hactivation region
print("\n== strings near 'hactivation' occurrences ==")
for m in re.finditer(rb'[Hh]activation', d):
    s = max(0, m.start()-70); e = min(len(d), m.end()+70)
    print(hex(BASE+m.start()), re.sub(rb'[^\x20-\x7e]', b'.', d[s:e]).decode())
