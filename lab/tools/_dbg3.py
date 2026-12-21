import capstone
BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
data = open(BIN,'rb').read()
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True

targets = {
 0x1003b8b8f: 'Hactivation is enabled',
 0x1003b7b4c: 'Could not find an activation record',
 0x1003b62f8: 'Request missing required key: %@',
 0x1003bccdd: 'Activation record is missing the account token XML',
}
want_hex = {('%x' % v): v for v in targets}
hits = []
mnems = {}
for insn in md.disasm(data[0:0x476000], 0x100000000):
    os_ = insn.op_str
    for hx, va in want_hex.items():
        if hx in os_:
            hits.append((insn.address, insn.mnemonic, os_, va))
    # record which mnemonics carry 0x1003b/0x1003c immediates at all
print('direct-immediate hits:', len(hits))
for h in hits[:40]:
    print('   %08x  %-6s %-40s -> 0x%x' % h)

# also: what mnemonics appear at all (sanity that decoding works)
from collections import Counter
c = Counter()
n=0
for insn in md.disasm(data[0:0x100000], 0x100000000):
    c[insn.mnemonic]+=1; n+=1
print('\nsanity: decoded', n, 'insns in first 1MB; top mnemonics:', c.most_common(8))
