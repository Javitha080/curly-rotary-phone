"""Extract printable strings from a Mach-O and filter activation/notification names."""
import re
import sys
from pathlib import Path

path = Path(sys.argv[1])
data = path.read_bytes()

# __cstring-style printable runs
pat = re.compile(rb"[\x20-\x7e]{6,200}")
found = []
for m in pat.finditer(data):
    s = m.group().decode("ascii", "ignore")
    found.append((m.start(), s))

needles = sys.argv[2:] or ["Notification", "notification", "notify", "Notif"]
seen = set()
for off, s in found:
    if any(n in s for n in needles):
        if s in seen:
            continue
        seen.add(s)
        print(f"0x{off:08x}  {s}")
