BIN = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
data = open(BIN,'rb').read()
needles = [
    b'Request missing required key: ',
    b'Activation record is missing the account token XML',
    b'Could not find an activation record',
    b'Hactivation is enabled',
    b'Failed to receive request from host',
]
for n in needles:
    pos = 0
    hits=[]
    while True:
        i = data.find(n, pos)
        if i < 0: break
        hits.append(i); pos = i+1
    print(f'{n[:55]!r}')
    for i in hits[:6]:
        va = 0x100000000 + i
        # find NUL-terminated end
        end = data.find(b'\x00', i)
        s = data[i:end]
        print(f'   fileoff=0x{i:x}  va=0x{va:x}  str={s[:110]!r}')
    print()
