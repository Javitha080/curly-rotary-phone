import sys, capstone
sys.path.insert(0, r'lab\tools')
import ma_xref as X

BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
data = open(BIN, 'rb').read()
def rva(va): return va - 0x100000000
def rd(va, n): return data[rva(va):rva(va)+n]

md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True

# full body of _copy_system_container_path
start, end = 0x100311710, 0x1003118a0
print("=== _copy_system_container_path 0x%x -> 0x%x ===" % (start, end))
for i in md.disasm(rd(start, end-start), start):
    print("%08x  %-24s %s" % (i.address, i.mnemonic, i.op_str))

# and its string refs
print("\n--- strings it materialises ---")
for va in (0x100311710, 0x100311720, 0x100311730, 0x100311740, 0x100311750, 0x100311760, 0x100311770, 0x100311780, 0x100311790, 0x1003117a0, 0x1003117b0, 0x1003117c0, 0x1003117d0, 0x1003117e0, 0x1003117f0, 0x100311800, 0x100311810, 0x100311820, 0x100311830):
    ins = list(md.disasm(rd(va, 16), va))
    if len(ins) >= 2 and ins[0].mnemonic == 'adrp':
        base = int(ins[0].op_str.split('#')[1], 16)
        off = 0
        for k in ins[1:]:
            if k.mnemonic == 'add' and 'x' in k.op_str and '#' in k.op_str:
                off = int(k.op_str.split('#')[1], 16)
        tgt = base + off
        s = X.cstr(tgt) or X.cfstr(tgt)
        if s:
            print("  %08x -> %#x = %r" % (va, tgt, s[:90]))
