import re
p = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
d = open(p, 'rb').read()
for pat in [b'data_ark', b'/var/mobile/Library', b'activation_records', b'ActivationRecord',
            b'Library/Activation', b'/var/mobile/', b'systemgroup']:
    seen = set()
    for m in re.finditer(re.escape(pat), d):
        s = max(0, m.start() - 80)
        e = min(len(d), m.end() + 140)
        frag = d[s:e]
        txt = re.sub(rb'[^\x20-\x7e]', b'.', frag).decode()
        if txt in seen:
            continue
        seen.add(txt)
        print(pat.decode(), hex(m.start()), txt)
        if len(seen) >= 8:
            break
    print('---')
