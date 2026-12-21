import capstone
BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
data = open(BIN,'rb').read()
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True

PAGE = '0x1003b8000'
page_hits = []
add_hits = []
for insn in md.disasm(data[0:0x476000], 0x100000000):
    os_ = insn.op_str
    if insn.mnemonic == 'adrp' and PAGE in os_:
        page_hits.append((insn.address, insn.mnemonic, os_))
    if insn.mnemonic == 'add' and '#0xb8f' in os_:
        add_hits.append((insn.address, insn.mnemonic, os_))
print('adrp to page', PAGE, ':', len(page_hits))
for h in page_hits[:25]: print('   %08x %-6s %s' % h)
print('\nadd #0xb8f:', len(add_hits))
for h in add_hits[:25]: print('   %08x %-6s %s' % h)

# what pages DO get adrp'd near 0x1003b?
import collections
pg = collections.Counter()
for insn in md.disasm(data[0:0x476000], 0x100000000):
    if insn.mnemonic=='adrp' and '0x1003b' in insn.op_str:
        pg[insn.op_str]+=1
print('\nadrp pages in 0x1003b*:', pg.most_common(10))
