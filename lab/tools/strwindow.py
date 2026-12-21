"""Dump printable strings in a byte-offset window of a file."""
import re
import sys
from pathlib import Path

path = Path(sys.argv[1])
lo = int(sys.argv[2], 0)
hi = int(sys.argv[3], 0)
data = path.read_bytes()[lo:hi]
for m in re.finditer(rb"[\x20-\x7e]{4,300}", data):
    print(f"0x{lo + m.start():08x}  {m.group().decode('ascii', 'ignore')}")
