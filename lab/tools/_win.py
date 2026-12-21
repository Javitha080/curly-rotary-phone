import capstone
BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
data = open(BIN,'rb').read()
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True

def show(va, before=48, after=48):
    start = va - before
    print(f'\n===== around 0x{va:x} =====')
    for i in md.disasm(data[start-0x100000000: start-0x100000000+before+after], start):
        mark = '  <== ' if i.address == va else '      '
        print('%s%08x  %-24s %s' % (mark, i.address, i.mnemonic, i.op_str))

show(0x1003114e8)
show(0x100304e6c)
