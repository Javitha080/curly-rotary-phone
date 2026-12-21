"""gate73 — the DeveloperMode predicate chain in lockdownd.

From gate72:
  spawn_service_agent (fn 0x10001fd04) reads cfg['DeveloperModeRequired'];
  if truthy it consults predicate 0x10000cd1c; tbz -> 0x100020294 (refusal).
  A __const key-pair table {com.apple.security.mac.amfi, DeveloperModeStatus}
  sits at 0x1000bd598/0x1000bd5a0.

Questions:
  Q1 what does predicate 0x10000cd1c check?  (candidate: live DevMode state)
  Q2 what happens on the refusal path 0x100020294?
  Q3 who reads the __const key-pair table (the DeveloperModeStatus backend)?
  Q4 decode the sibling cfstrings in the spawn region (0x1000cbf80-0x1000cc040)
     and the service_ark_load pair (0x1000c4960/0x1000c4980).

Read-only. Evidence: lab/logs/gate73-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\lockdownd"
)
TEXT_BASE = 0x100000000

m = M.MachO(str(BIN))
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.skipdata = True

text = next(s for s in m.sections if s["name"] == "__text")
text_va, text_size = text["addr"], text["size"]
text_off = text.get("offset") or m.vm_to_off(text_va)
text_bytes = m.data[text_off:text_off + text_size]
cstr_sec = next(s for s in m.sections if s["name"] == "__cstring")
cstr_va = cstr_sec["addr"]
cstr_off = cstr_sec.get("offset") or m.vm_to_off(cstr_va)
cstr_bytes = m.data[cstr_off:cstr_off + cstr_sec["size"]]

L: list[str] = []


def out(line: str = "") -> None:
    L.append(line)
    print(line)


def decode_ptr(val: int) -> int:
    return (val & 0xFFFFFFFF) | TEXT_BASE


def cstr_at(va: int) -> str:
    i = va - cstr_va
    if not 0 <= i < len(cstr_bytes):
        return ""
    e = cstr_bytes.find(b"\x00", i)
    s = cstr_bytes[i:e].decode("utf-8", "replace")
    return s


def cfstr_at(va: int) -> str:
    """va = struct base (isa at +0, chars at +16, len at +24)."""
    try:
        off = m.vm_to_off(va)
        chars = decode_ptr(struct.unpack_from("<Q", m.data, off + 16)[0])
        ln = struct.unpack_from("<Q", m.data, off + 24)[0]
        if 0 < ln < 512:
            i = chars - cstr_va
            if 0 <= i < len(cstr_bytes):
                return cstr_bytes[i:i + ln].decode("utf-8", "replace")
    except Exception:
        pass
    return ""


def se(v: int, bits: int) -> int:
    s = 1 << (bits - 1)
    return (v & (s - 1)) - (v & s)


def adrp_target(pc: int, w: int) -> int:
    immlo = (w >> 29) & 0x3
    immhi = (w >> 5) & 0x7FFFF
    imm = se((immhi << 2) | immlo, 21)
    return (pc & ~0xFFF) + (imm << 12)


def scan_refs(addrs: set[int]) -> dict[int, list[int]]:
    hits: dict[int, list[int]] = {}
    n = len(text_bytes) // 4
    words = struct.unpack_from("<%dI" % n, text_bytes, 0)
    for i in range(n - 1):
        w = words[i]
        if (w & 0x9F000000) != 0x90000000:
            continue
        pc = text_va + i * 4
        page = adrp_target(pc, w)
        w2 = words[i + 1]
        if (w2 & 0xFFC00000) == 0x91000000:
            imm12 = (w2 >> 10) & 0xFFF
            sh = (w2 >> 22) & 1
            tgt = page + (imm12 << (12 if sh else 0))
            if tgt in addrs:
                hits.setdefault(pc, []).append(tgt)
        if (w2 & 0xFFC00000) == 0xF9400000:
            imm12 = (w2 >> 10) & 0xFFF
            tgt = page + (imm12 << 3)
            if tgt in addrs:
                hits.setdefault(pc, []).append(tgt)
        if (w2 & 0xFFC00000) == 0x91000000 or True:
            pass
    return hits


def disasm_window(start: int, count: int = 72, label: str = "") -> None:
    if label:
        out(f"  [{label}] {start:#x}")
    off = m.vm_to_off(start)
    blob = m.data[off:off + count * 4]
    regs: dict[str, int] = {}
    for ins in md.disasm(blob, start):
        sym = m.symbol_at(ins.address) or ""
        s = f"    {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}   {sym}"
        ops = [o.strip() for o in ins.op_str.split(",")]
        if ins.mnemonic in ("adrp", "adr") and len(ops) > 1 and ops[1].startswith("#0x"):
            regs[ops[0]] = int(ops[1][1:], 16)
        if ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") and ops[0] in regs:
            v = regs[ops[0]] + int(ops[2][1:], 16)
            t = cfstr_at(v) or cstr_at(v)
            if t and all(32 <= ord(c) < 127 for c in t):
                s += f"   ; -> '{t}'"
        if ins.mnemonic == "ldr" and len(ops) >= 2 and ops[0] in regs and ops[1].startswith("["):
            pass
        out(s)


# --- Q1: predicate ----------------------------------------------------------
out("=== Q1 predicate 0x10000cd1c ===")
disasm_window(0x10000cd1c, 96, "pred head")

# --- Q2: refusal path -------------------------------------------------------
out("\n=== Q2 refusal path 0x100020294 ===")
disasm_window(0x100020294, 72, "refusal")

# --- Q3: key-pair table reader ---------------------------------------------
out("\n=== Q3 readers of __const table 0x1000bd590..0x1000bd5a8 ===")
table_addrs = {0x1000bd588, 0x1000bd590, 0x1000bd598, 0x1000bd5a0, 0x1000bd5a8, 0x1000bd5b0}
refs = scan_refs(table_addrs)
if not refs:
    out("  no adrp+add/ldr refs to table slots")
for pc in sorted(refs):
    out(f"\n  ref @ {pc:#x} -> {[hex(a) for a in refs[pc]]}")
    disasm_window(max(text_va, pc - 0x40), 72)
# raw neighborhood of the table
out("\n  table neighborhood:")
soff = m.vm_to_off(0x1000bd560)
for k in range(0, 16):
    slot = 0x1000bd560 + k * 8
    q = struct.unpack_from("<Q", m.data, m.vm_to_off(slot))[0]
    d = decode_ptr(q)
    note = cfstr_at(d) or cstr_at(d)
    if note and not all(32 <= ord(c) < 127 for c in note):
        note = ""
    out(f"    {slot:#x}: {q:#018x} -> {d:#x} {note!r}")

# --- Q4: sibling cfstrings --------------------------------------------------
out("\n=== Q4 sibling cfstrings ===")
for base in (0x1000c4960, 0x1000c4980, 0x1000c49a0,
             0x1000cbf90, 0x1000cbfb0, 0x1000cbfd0, 0x1000cbff0,
             0x1000cc010, 0x1000cc030, 0x1000c48f0, 0x1000c4910):
    out(f"  cfstring base {base:#x}: {cfstr_at(base)!r}")

dest = pathlib.Path(__file__).resolve().parents[1] / "logs" / "gate73-out.txt"
dest.write_text("\n".join(L), encoding="utf-8", errors="replace")
print(f"\nSAVED {len(L)} lines -> {dest}")
