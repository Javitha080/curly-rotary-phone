"""gate143 -- resolve keygen-path imports + worker key-load origin.

H1/H2: is the ARS sign key device-generated (H2) or handshake-derived (H1)?

Sections:
  [A] resolve auth stubs called in generateSession/keygen path:
      0x10034eb6c (w0=4 -> session+0x20), 0x10034ef0c, 0x10034ec6c,
      0x10034e87c (block _2 mark), 0x10034f04c/0x10034f12c/0x10034f00c
      -> import names via got_binds (stub decode: adrp+add+ldr+braa)
  [B] worker pre-window 0x100286c70..0x100286d10 -- where are x12/x25/x28
      (the key-load base regs) set? trace back to frame/session
  [C] scan generateSession body 0x100328d08..0x100328e60 for ALL bl
      targets -> resolve (any SecKey*/aks*/cc* import?)
  [D] scan keygen trampoline + its FSM continuation region for SecKey*/aks*
      import bls: 0x100340ea8..0x1003411c8 done, plus worker 0x1002869e0..
      0x1002887bc already known import-free -- instead scan the KEYGEN
      worker: find div-0xf5d9 idx-0x718 dispatch target (keygen slot) and
      window it for imports

Evidence: lab/logs/gate143-out.txt
"""
from __future__ import annotations

import pathlib
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import capstone  # noqa: E402
import fixups  # noqa: E402
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
m = M.MachO(str(BIN))
data = m.data
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
md.skipdata = True
L: list[str] = []
fixups_got = dict(fixups.got_binds())

syms = []
p = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\disasm"
    r"\syms-mad-24B156.txt")
for line in p.read_text(encoding="utf-8", errors="replace").splitlines():
    if "  " in line:
        a, n = line.split("  ", 1)
        try:
            syms.append((int(a, 16), n))
        except ValueError:
            pass
syms.sort()


def name_at(va: int) -> str:
    best = ("", 0)
    for d, n in syms:
        if d <= va and n:
            best = (n, d)
        elif d > va:
            break
    if best[0]:
        return "%s+%s" % (best[0], hex(va - best[1])) if va != best[1] else best[0]
    return "?"


def disasm_list(va0: int, va1: int) -> list:
    out = []
    cur = va0
    while cur < va1:
        oo = m.vm_to_off(cur)
        if oo is None:
            cur += 4
            continue
        take = min(0x8000, va1 - cur, len(data) - oo)
        got = list(md.disasm(data[oo:oo + take], cur))
        if not got:
            cur += 4
            continue
        out.extend(got)
        cur = got[-1].address + got[-1].size
    return out


# --- stub resolver (gate133 pattern) ---------------------------------------
# __auth_stubs 0x10034e1fc..0x10034f4ec
STUB_LO, STUB_HI = 0x10034E1FC, 0x10034F4EC


def resolve_stub(stub_va: int) -> str:
    """Decode stub: adrp x16/add x16/ldr x16,[x17]/braa -> got slot name."""
    insns = disasm_list(stub_va, min(stub_va + 0x30, STUB_HI + 0x10))
    adrp = {}
    for ins in insns:
        ops = [x.strip() for x in ins.op_str.split(",")]
        if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
            adrp[ops[0]] = int(ops[1][1:], 16)
        elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
                and ops[0] in adrp and ops[1] in adrp:
            adrp[ops[0]] = adrp[ops[1]] + int(ops[2][1:], 16)
        elif ins.mnemonic == "ldr" and "[" in ins.op_str and ops[0] in adrp:
            inner = ins.op_str.split("[")[1].split("]")[0]
            parts = [q.strip() for q in inner.split(",")]
            base = parts[0]
            if base in adrp:
                off = int(parts[1].lstrip("#"), 0) if len(parts) >= 2 and \
                    parts[1].startswith("#") else 0
                slot = adrp[base] + off
                nm = fixups_got.get(slot)
                if nm:
                    return "%s -> slot %s = %s" % (
                        hex(stub_va), hex(slot), nm)
                return "%s -> slot %s (unbound)" % (hex(stub_va), hex(slot))
        elif ins.mnemonic in ("braa", "br", "b"):
            break
    # fallback: linear scan got for nearest
    return "%s -> ? (no slot)" % hex(stub_va)


L.append("[A] auth-stub resolutions:")
for va in (0x10034EB6C, 0x10034EF0C, 0x10034EC6C, 0x10034E87C,
           0x10034F04C, 0x10034F12C, 0x10034F00C, 0x10034F11C,
           0x10034F05C, 0x10034E80C):
    L.append("   " + resolve_stub(va))

# --- [C] generateSession bl targets ----------------------------------------
L.append("")
L.append("[C] generateSession 0x100328d08..0x100328e60 bl targets:")
for ins in disasm_list(0x100328D08, 0x100328E60):
    if ins.mnemonic == "bl":
        try:
            t = int(ins.op_str.lstrip("#"), 16)
            nm = fixups_got.get(t) or name_at(t)
            L.append("   %s: bl %s = %s" % (hex(ins.address), hex(t), nm))
        except ValueError:
            pass

# --- [B] worker pre-window --------------------------------------------------
L.append("")
L.append("[B] worker pre-window 0x100286c70..0x100286d10 (key-load base regs):")
adrp: dict = {}
for ins in disasm_list(0x100286C70, 0x100286D10):
    ops = [x.strip() for x in ins.op_str.split(",")]
    note = ""
    if ins.mnemonic == "adrp" and len(ops) > 1 and ops[1].startswith("#0x"):
        adrp[ops[0]] = int(ops[1][1:], 16)
    elif ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") \
            and ops[0] in adrp and ops[1] in adrp:
        t = adrp[ops[1]] + int(ops[2][1:], 16)
        adrp[ops[0]] = t
        note = "  ; -> %s" % hex(t)
    elif ins.mnemonic == "bl":
        try:
            t = int(ins.op_str.lstrip("#"), 16)
            note = "  ; -> %s %s" % (hex(t), fixups_got.get(t) or name_at(t))
        except ValueError:
            pass
    mark = ""
    if ops and ops[0] in ("x12", "x25", "x28", "x8") and \
            ins.mnemonic in ("mov", "adrp", "add", "ldr"):
        mark = " <== basereg"
    L.append("    %s: %s %s%s%s" % (
        hex(ins.address), ins.mnemonic, ins.op_str, note, mark))

# --- [D] keygen FSM slot target --------------------------------------------
# keygen trampoline uses eor #0x72 idx +0x718, div 0xf5d9.
# Dispatch: ldr x8,[x8, w9, uxtw #3] where w9 = (decoded + 0x718) & 0xff
# The slot = table[0x1003e3fb0 + 8*(idx)]. We know the trampoline's final
# idx is computed at runtime; but the KNOWN keygen continuation is the
# target of div 0xf5d9 with idx 0x718 -> compute slot VA:
#   table base 0x1003e3fb0, fmt 0x8008 x 1978 -> slot(i) = base + 8*i
# idx for keygen = 0x718? No: add w9,#0x718 then ldr [x8,w9,uxtw#3]
# -> slot index = 0x718 + (decoded & 0xff). The DECODED byte varies.
# Instead: find movz x17,#0xf5d9 sites with add #0x718 nearby -> those are
# keygen trampolines; the actual continuation target is a specific slot.
# Simpler: gate notes say keygen eor #0x72 idx +0x718 tables 0x1003a3480/
# 0x1003a3580 -> the CONTINUATION is the fn that the trampoline reaches.
# We already know trampoline 0x100340ea8 IS the keygen entry. Its target
# = table slot. Let's decode the slot for the FIXED part: the ldr uses
# w9 = (stuff + 0x718) & 0xff -- runtime. So scan for the KNOWN keygen
# continuation: the fn containing div 0xf5d9 with add #0x718.
L.append("")
L.append("[D] keygen continuation: movz x17,#0xf5d9 sites with +0x718 idx:")
sites = []
for ins in disasm_list(0x1001EF000, 0x100210000):
    if ins.mnemonic == "mov" and ins.op_str.startswith("x17, #0xf5d9"):
        sites.append(ins.address)
for s in sites:
    # look back 0x40 for add wN, wM, #0x718
    ctx = disasm_list(max(0x1001EF000, s - 0x50), s + 4)
    is_keygen = any("#0x718" in i.op_str and i.mnemonic == "add"
                    for i in ctx)
    if is_keygen:
        L.append("   keygen trampoline site %s | %s" % (hex(s), name_at(s)))
        # the dispatch ldr is right before; slot target = table[idx]
        # find the ldr x8,[x8, w9, uxtw #3] before it
        for i in reversed(ctx):
            if i.mnemonic == "ldr" and "uxtw #3" in i.op_str:
                L.append("     dispatch ldr %s: %s %s" % (
                    hex(i.address), i.mnemonic, i.op_str))
                break

# window the keygen continuation region: the trampoline 0x100340ea8's
# target is a slot in table; from gate142 [A] the ldr is at 0x100340f98
# with w9 = (decoded + 0x718) & 0xff. The FIXED base idx = 0x718.
# slot VA = 0x1003e3fb0 + 8*(0x718 + byte). We can't know byte statically
# for one site, BUT the trampoline's decoded byte is deterministic per
# call-site state... Instead, dump slots 0x718..0x818 and window any
# that look like functions (pacibsp).
L.append("")
L.append("[D2] table slots 0x718..0x738 (keygen idx range):")
tbl = m.vm_to_off(0x1003E3FB0)
for i in range(0x718, 0x739):
    off = tbl + 8 * i
    import struct as _st
    q = _st.unpack_from("<Q", data, off)[0]
    tgt = q & 0xFFFFFFFF
    if tgt > 0xFFFFFFFF:
        tgt |= 0x100000000
    L.append("   idx %s slot %s q=%016x -> %s | %s" % (
        hex(i), hex(0x1003E3FB0 + 8 * i), q, hex(tgt), name_at(tgt)))

outp = pathlib.Path(
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs"
    r"\gate143-out.txt")
outp.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("\n".join(L))
print("\nSAVED %d lines -> %s" % (len(L), outp))
