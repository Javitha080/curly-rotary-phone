"""Find legacy mad/activation_records path strings in the target binary."""
import re

PATH = r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd"
BASE = 0x100000000

data = open(PATH, "rb").read()
for needle in (b"activation_records", b"Library/mad", b"data_ark.plist", b"mad/", b"legacy"):
    print("==", needle)
    for m in re.finditer(re.escape(needle), data):
        start = data.rfind(b"\x00", max(0, m.start() - 200), m.start()) + 1
        end = data.find(b"\x00", m.start())
        s = data[start:end]
        if len(s) > 300:
            continue
        print("  file+0x%x va=0x%x %r" % (start, BASE + start, s))

# printable strings containing 'mad' or 'records'
print("== candidate full strings")
seen = set()
for m in re.finditer(rb"[ -~]{6,}", data):
    s = m.group()
    if (b"/mad" in s or b"records" in s or b"activation" in s) and len(s) < 200:
        if s in seen:
            continue
        seen.add(s)
        print("  0x%x %r" % (BASE + m.start(), s))
