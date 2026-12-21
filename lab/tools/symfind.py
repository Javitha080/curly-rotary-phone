"""Find symbols in mobileactivationd by substring."""
from __future__ import annotations

import struct
import sys

import qdis

needle = sys.argv[1].lower()
symoff, nsyms, stroff, _ = qdis.symtab
raw = qdis.RAW
for i in range(nsyms):
    nsx, nty, nsec, ndsc, nval = struct.unpack_from("<IBBHQ", raw, symoff + 16 * i)
    end = raw.find(b"\x00", stroff + nsx)
    try:
        name = raw[stroff + nsx:end].decode("utf-8")
    except UnicodeDecodeError:
        continue
    if needle in name.lower():
        print("0x%x %s" % (nval, name))
