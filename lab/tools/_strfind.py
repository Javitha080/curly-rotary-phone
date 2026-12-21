import re, pathlib, sys

p = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
d = p.read_bytes()
for pat in sys.argv[1:]:
    b = pat.encode()
    print('---', pat)
    for m in re.finditer(re.escape(b), d):
        s = d[max(0, m.start()-48):m.start()+96]
        print(hex(m.start()), ''.join(chr(c) if 32 <= c < 127 else '.' for c in s))
