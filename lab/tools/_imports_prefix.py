"""List undefined (imported) symbols matching a prefix, with stub addrs."""
from __future__ import annotations

import pathlib
import struct
import sys

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
                   r"\usr\libexec\mobileactivationd")
RAW = BIN.read_bytes()

ncmds = struct.unpack_from("<I", RAW, 16)[0]
off = 32
symtab = None
for _ in range(ncmds):
    cmd, sz = struct.unpack_from("<II", RAW, off)
    if cmd == 2:
        symtab = struct.unpack_from("<IIII", RAW, off + 8)
    off += sz
symoff, nsyms, stroff, _ = symtab
prefix = sys.argv[1] if len(sys.argv) > 1 else "_xpc_"
for i in range(nsyms):
    strx, nt, ns, nd, nv = struct.unpack_from("<IBBHQ", RAW, symoff + i * 16)
    e = RAW.find(b"\x00", stroff + strx)
    name = RAW[stroff + strx:e].decode("utf-8", "replace")
    if name.startswith(prefix):
        print(f"{nv:#014x} type={nt:#04x} {name}")
