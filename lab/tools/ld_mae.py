"""Resolve fn_0x10002a924's exact predicate.
  - read global 0x1000d1ca8 -> pointer -> likely an objc selector / class ptr
  - resolve stub 0x1000965a0 (is it objc_msgSend? a MAE helper?)
  - dump the stub table entry and any cstring it points at
Also dump the __objc_classname / selector strings near the resolved pointer."""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=200):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def show(label, va):
    try:
        raw = qword(va)
    except Exception as e:
        print(f"  {label} {va:#x}: unreadable ({e})")
        return
    tgt = dec(raw)
    s = read_cstr(tgt)
    print(f"  {label} {va:#x} = {raw:#018x} -> {tgt:#x} = {s!r}")

print("=== globals used by fn_0x10002a924 ===")
show("slot", 0x1000D1CA8)

# resolve through one more level if it's a pointer-to-pointer
try:
    p = dec(qword(0x1000D1CA8))
    show("  ->slot", p)
except Exception:
    pass

print("\n=== stub 0x1000965a0 ===")
try:
    n = m.stub_name(0x1000965A0)
    print(f"  stub_name = {n!r}")
except Exception as e:
    print(f"  stub_name err: {e}")

# brute: what does the plt stub at 0x1000965a0 load?
import capstone
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
off0 = m.vm_to_off(0x1000965A0)
print("  disasm:")
for insn in md.disasm(data[off0:off0 + 32], 0x1000965A0):
    print(f"    {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}")
    if insn.mnemonic in ("br", "b", "ret"): break

# the adrp/ldr target of the stub -> lazy symbol pointer
print("\n=== lazy/nonlazy symbol pointers ===")
try:
    print("  imports containing 'MAE' or 'Activation':")
    for imp in m.imports():
        nm = imp if isinstance(imp, str) else str(imp)
        if "MAE" in nm or "Activation" in nm or "activation" in nm:
            print(f"    {nm}")
except Exception as e:
    print(f"  imports err: {e}")

print("\n=== cstrings near 'Activat' in lockdownd ===")
i = 0
cnt = 0
while cnt < 40:
    i = data.find(b"Activat", i)
    if i == -1: break
    s = data.rfind(b"\x00", 0, i) + 1
    e = data.index(b"\x00", i)
    txt = data[s:e].decode("utf-8", "replace")
    if 3 < len(txt) < 90 and all(32 <= ord(c) < 127 for c in txt):
        print(f"  {TEXT + s:#x} = {txt!r}")
        cnt += 1
    i += 1
