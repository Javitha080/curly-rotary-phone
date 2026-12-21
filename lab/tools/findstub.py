"""Find __stubs / __auth_stubs entries whose resolved import name matches a substring.

usage: py findstub.py <macho> <substr> [substr...]
"""
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, "lab/tools")
from macho_tool import MachO

m = MachO(sys.argv[1])
subs = sys.argv[2:]
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
for sec in m.sections:
    if sec["name"] not in ("__stubs", "__auth_stubs"):
        continue
    a = sec["addr"]
    end = a + sec["size"]
    code = m.read(a, sec["size"])
    starts = []
    cur = None
    for insn in md.disasm(code, a):
        if cur is None:
            cur = insn.address
        if insn.mnemonic in ("br", "braa", "brab"):
            starts.append(cur)
            cur = None
    for s in starts:
        nm = m.stub_name(s)
        if nm and any(x in nm for x in subs):
            print(f"{s:#x} {nm}")
