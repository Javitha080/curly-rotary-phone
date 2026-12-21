"""gate70 — lockdownd xref: com.apple.amfi.lockdown offer gate + DeveloperModeStatus.

Adapted from ld_xref2.py (chained-fixup-aware, proven on this binary).
Questions:
  Q1 why is com.apple.amfi.lockdown refused at Hello? (offer-gate condition)
  Q2 how is SetValue(com.apple.security.mac.amfi/DeveloperModeStatus) handled?
  Q3 who references Developer Mode strings at all?

Read-only. Evidence: lab/logs/gate70-out.txt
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

TARGETS = [
    b"com.apple.amfi.lockdown",
    b"DeveloperModeStatus",
    b"com.apple.security.mac.amfi",
    b"AMFIShowOverridePath",
    b"Developer mode",
    b"developer mode",
    b"DeveloperMode",
]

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


def find_cstr(target: bytes) -> int | None:
    i = cstr_bytes.find(target)
    return None if i < 0 else cstr_va + i


def find_cfstrings(cstr: int) -> list[tuple[int, int]]:
    res = []
    for s in m.sections:
        if not s.get("name", "").startswith("__cfstring"):
            continue
        off = s.get("offset") or m.vm_to_off(s["addr"])
        blob = m.data[off:off + s["size"]]
        for i in range(0, len(blob) - 31, 8):
            ptr = struct.unpack_from("<Q", blob, i)[0]
            if decode_ptr(ptr) == cstr:
                ln = struct.unpack_from("<Q", blob, i + 24)[0]
                res.append((s["addr"] + i, ln))
    return res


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
        if (w2 & 0xFFC00000) == 0x91000000:  # add imm
            imm12 = (w2 >> 10) & 0xFFF
            sh = (w2 >> 22) & 1
            tgt = page + (imm12 << (12 if sh else 0))
            if tgt in addrs:
                hits.setdefault(pc, []).append(tgt)
        if (w2 & 0xFFC00000) == 0xF9400000:  # ldr imm
            imm12 = (w2 >> 10) & 0xFFF
            tgt = page + (imm12 << 3)
            if tgt in addrs:
                hits.setdefault(pc, []).append(tgt)
    return hits


def enclose(va: int) -> int:
    lo = max(text_va, va - 0x6000)
    for a in range(va & ~3, lo, -4):
        w = struct.unpack_from("<I", m.data, m.vm_to_off(a))[0]
        if w in (0xD503233F, 0xD503237F):
            return a
    return va


def disasm_window(start: int, count: int = 60, label: str = "") -> None:
    if label:
        out(f"    [{label}] {start:#x}")
    off = m.vm_to_off(start)
    blob = m.data[off:off + count * 4]
    # string annotations: adrp+add results
    regs: dict[str, int] = {}
    for ins in md.disasm(blob, start):
        sym = m.symbol_at(ins.address) or ""
        s = f"    {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}   {sym}"
        ops = [o.strip() for o in ins.op_str.split(",")]
        if ins.mnemonic in ("adrp", "adr") and len(ops) > 1 and ops[1].startswith("#0x"):
            regs[ops[0]] = int(ops[1][1:], 16)
        if ins.mnemonic == "add" and len(ops) > 2 and ops[2].startswith("#0x") and ops[0] in regs:
            v = regs[ops[0]] + int(ops[2][1:], 16)
            try:
                i = m.data.index(b"\x00", m.vm_to_off(v))
                raw = m.data[m.vm_to_off(v):i][:80].decode("utf-8", "replace")
                if raw and all(32 <= ord(c) < 127 for c in raw):
                    s += f"   ; -> '{raw}'"
            except Exception:
                pass
        out(s)


for target in TARGETS:
    va = find_cstr(target)
    if va is None:
        out(f"\n=== {target.decode(errors='replace')!r} NOT FOUND in __cstring")
        continue
    cfs = find_cfstrings(va)
    out(f"\n=== {target.decode(errors='replace')!r} cstring @ {va:#x} "
        f"cfstrings: {[(hex(a), l) for a, l in cfs]}")
    addrs = {va, *(a for a, _ in cfs)}
    refs = scan_refs(addrs)
    out(f"    code refs: {len(refs)}")
    for pc in sorted(refs):
        fn = enclose(pc)
        sym = m.symbol_at(fn) or m.symbol_at(pc) or "?"
        out(f"\n  ref @ {pc:#x}  (fn {fn:#x} {sym})  -> {[hex(a) for a in refs[pc]]}")
        disasm_window(max(text_va, pc - 0x80), 72)

dest = pathlib.Path(__file__).resolve().parents[1] / "logs" / "gate70-out.txt"
dest.write_text("\n".join(L), encoding="utf-8", errors="replace")
print(f"\nSAVED {len(L)} lines -> {dest}")
