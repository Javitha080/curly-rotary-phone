import re, sys
old = r"lab\pulled\24B156-remote\24B156__iPhone13,2_3\usr\libexec\rapportd"
new = r"lab\pulled\27.3-remote\24C69__iPhone13,2_3\usr\libexec\rapportd"
a = open(old,"rb").read(); b = open(new,"rb").read()
def strs(d, minlen=8):
    out = {}
    for m in re.finditer(rb"[ -~]{%d,}" % minlen, d):
        out.setdefault(m.group().decode("ascii","replace"), m.start())
    return out
sa, sb = strs(a), strs(b)
only_a = sorted(set(sa)-set(sb), key=lambda s: sa[s])
print("old-only", len(only_a))
for s in only_a:
    print(f"  - {sa[s]:#08x} {s[:200]}")
