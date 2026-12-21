import re
import sys

path = sys.argv[1]
rx = re.compile(sys.argv[2], re.I) if len(sys.argv) > 2 else re.compile(r"home", re.I)
skip = re.compile(r"Ammolite|CoreBrightness|MorphableItem|UICore|wifid|symptomsd", re.I)
mx = int(sys.argv[3]) if len(sys.argv) > 3 else 400

n = 0
for line in open(path, encoding="utf-8", errors="replace"):
    line = re.sub(r"\x1b\[[0-9;]*m", "", line).rstrip()
    if not line:
        continue
    if skip.search(line):
        continue
    if rx.search(line):
        n += 1
        print(line[:320])
        if n >= mx:
            print("... truncated at", mx)
            break
print("--", n, "lines")
