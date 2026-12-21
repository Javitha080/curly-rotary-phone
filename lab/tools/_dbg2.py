import struct, capstone
BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
data = open(BIN,'rb').read()

def all_occ(n):
    out=[]; pos=0
    while True:
        i = data.find(n, pos)
        if i<0: break
        out.append(i); pos=i+1
    return out

WANT = 0x1003b8b8f
print('string byte occurrences of b"Hactivation is enabled":')
for i in all_occ(b'Hactivation is enabled'):
    print('   fileoff 0x%x  va 0x%x' % (i, 0x100000000+i))

print('\n8-byte pointer slots containing 0x%x:' % WANT)
q = struct.pack('<Q', WANT)
for i in all_occ(q):
    print('   slot fileoff 0x%x  va 0x%x' % (i, 0x100000000+i))

# also try the other copies
for i in all_occ(b'Hactivation is enabled'):
    va = 0x100000000+i
    q2 = struct.pack('<Q', va)
    slots = all_occ(q2)
    if slots:
        print(f'\n  copy at va 0x{va:x} is stored in slots: {[hex(0x100000000+s) for s in slots]}')
