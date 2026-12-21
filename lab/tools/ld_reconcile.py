"""Reconcile lockdownd cfstring refs: dump instructions at claimed ref sites.

ld_cfstr_refs.py claimed adrp+add refs to hactivation cfstrings at
0x10002b248 / 0x10002b84c / 0x10002c0e0 etc.  Verify each site computes
the cfstring VA (e.g. ShouldHactivate = 0x1000cdbe0) with correct ADRP math.
"""
import struct

LD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd'

SITES = [0x10002b248, 0x10002b84c, 0x10002c0e0, 0x10002b948, 0x10002b974,
         0x10002b98c, 0x10002b9a8, 0x10002bce0, 0x10002b9e8, 0x10002ba08,
         0x10002b700, 0x10002b718, 0x10002b73c, 0x10002b7e0, 0x10002b7f4,
         0x10002b69c]
CFSTR = {0x1000cdbe0: 'ShouldHactivate', 0x1000cdc80: 'we-are-overriding',
         0x1000cdca0: 'no-hactivation-override', 0x1000cdcc0: 'product_type',
         0x1000cdce0: 'has_telephony+should_hactivate', 0x1000cdd00: 'baseband_class',
         0x1000cdb40: 'MachineHack-unsupported', 0x1000cdba0: 'Overriding-machine',
         0x1000cf700: 'MachineHack'}

def main():
    with open(LD, 'rb') as f:
        data = f.read()
    # __text va=0x100000000 fo=0x1000.. actually fo = va - 0x100000000
    def rd(va, n=4):
        fo = va - 0x100000000
        return data[fo:fo+n]

    for site in SITES:
        w = struct.unpack('<I', rd(site))[0]
        if (w >> 24) & 0x1F != 0x10:  # ADRP
            print(f'{hex(site)}: not ADRP (word={hex(w)})')
            continue
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= (1 << 21)
        page = (site & ~0xFFF) + (imm << 12)
        rd_reg = w & 0x1F
        # look at next few insns for ADD immediate targeting rd_reg
        found = None
        for k in range(1, 6):
            w2 = struct.unpack('<I', rd(site + 4*k))[0]
            # ADD imm 64: sf=1 op=0 S=0, bits 28-24 = 10001
            if (w2 & 0xFFC00000) == 0x91000000:
                rn = (w2 >> 5) & 0x1F
                rd2 = w2 & 0x1F
                if rn == rd_reg:
                    imm12 = (w2 >> 10) & 0xFFF
                    sh = (w2 >> 22) & 1
                    if sh:
                        imm12 <<= 12
                    val = page + imm12
                    found = (val, k, rd2)
                    break
        if found:
            val, k, rd2 = found
            name = CFSTR.get(val, '')
            print(f'{hex(site)}: adrp -> {hex(page)}, +{k} add -> {hex(val)} {name}')
        else:
            print(f'{hex(site)}: adrp -> {hex(page)} (no following ADD) w={hex(w)}')

if __name__ == '__main__':
    main()
