"""gate72 — disassemble the DeveloperMode / service-name reference clusters
found by gate71b, identify the strings, and re-run the data-section scan with
struct-base addresses (gate71's data scan used chars-field VAs — 16 B off).

Questions:
  Q1 what string is at cstring 0x100098f57 (len 21, "DeveloperMode..." prefix)?
  Q2 what does lockdownd DO at the 3 DeveloperMode cfstring refs?
  Q3 what is the service-name dispatch cluster at 0x100020b00 (afc /
     installation_proxy) — is this the offer list, and where is its condition?
  Q4 data-table refs for DeveloperModeStatus / sec.mac.amfi with base VAs?

Read-only. Evidence: lab/logs/gate72-out.txt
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
        return "?"
    e = cstr_bytes.find(b"\x00", i)
    return cstr_bytes[i:e].decode("utf-8", "replace")


def find_cstr(t: bytes) -> int | None:
    i = cstr_bytes.find(t)
    return None if i < 0 else cstr_va + i


def find_cfstrings(cstr: int) -> list[int]:
    res = []
    for s in m.sections:
        if not s.get("name", "").startswith("__cfstring"):
            continue
        off = s.get("offset") or m.vm_to_off(s["addr"])
        blob = m.data[off:off + s["size"]]
        for i in range(0, len(blob) - 31, 8):
            if decode_ptr(struct.unpack_from("<Q", blob, i)[0]) == cstr:
                res.append(s["addr"] + i)  # chars field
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
    return hits


def enclose(va: int) -> int:
    lo = max(text_va, va - 0x8000)
    for a in range(va & ~3, lo, -4):
        w = struct.unpack_from("<I", m.data, m.vm_to_off(a))[0]
        if w in (0xD503233F, 0xD503237F):
            return a
    return va


def disasm_window(start: int, count: int = 64, label: str = "") -> None:
    if label:
        out(f"    [{label}] {start:#x}")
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
            try:
                txt = cstr_at(v)
                if txt and all(32 <= ord(c) < 127 for c in txt):
                    s += f"   ; -> '{txt}'"
            except Exception:
                pass
        out(s)


# --- Q1: strings ------------------------------------------------------------
out("=== Q1 strings ===")
va = find_cstr(b"DeveloperMode")
out(f"cstring @ {va:#x}: '{cstr_at(va)}'")
# scan a window of cstrings around it for context
i = va - cstr_va
win = cstr_bytes[max(0, i - 120):i + 160].split(b"\x00")
for w in win:
    if w:
        out(f"    ctx: {w.decode('utf-8', 'replace')!r}")
# the second cfstring struct (base 0x1000c4960) chars:
for chars in find_cfstrings(va):
    out(f"cfstring chars @ {chars:#x} (base {chars - 16:#x}): "
        f"'{cstr_at(decode_ptr(struct.unpack_from('<Q', m.data, m.vm_to_off(chars))[0]))}' len={struct.unpack_from('<Q', m.data, m.vm_to_off(chars + 8))[0]}")
    nb = chars + 16  # next struct's chars field
    nbp = decode_ptr(struct.unpack_from("<Q", m.data, m.vm_to_off(nb))[0])
    out(f"    next cfstring chars @ {nb:#x} -> cstr {nbp:#x}: '{cstr_at(nbp)}' "
        f"len={struct.unpack_from('<Q', m.data, m.vm_to_off(nb + 8))[0]}")

# --- Q2: DeveloperMode refs -------------------------------------------------
out("\n=== Q2 DeveloperMode cfstring ref sites ===")
addrs: set[int] = set()
if va is not None:
    for chars in find_cfstrings(va):
        addrs.update({chars - 16, chars, chars + 16})
refs = scan_refs(addrs)
for pc in sorted(refs):
    fn = enclose(pc)
    sym = m.symbol_at(fn) or m.symbol_at(pc) or "?"
    out(f"\n  ref @ {pc:#x} (fn {fn:#x} {sym}) -> {[hex(a) for a in refs[pc]]}")
    disasm_window(max(text_va, pc - 0x60), 80)

# --- Q3: service-name cluster ----------------------------------------------
out("\n=== Q3 service-name refs (afc / installation_proxy) ===")
svc_addrs: set[int] = set()
for needle in (b"com.apple.afc", b"com.apple.mobile.installation_proxy"):
    cva = find_cstr(needle)
    if cva:
        out(f"{needle.decode()}: cstr {cva:#x}")
        for chars in find_cfstrings(cva):
            svc_addrs.update({chars - 16, chars, chars + 16})
refs3 = scan_refs(svc_addrs)
for pc in sorted(refs3):
    fn = enclose(pc)
    sym = m.symbol_at(fn) or m.symbol_at(pc) or "?"
    out(f"\n  ref @ {pc:#x} (fn {fn:#x} {sym}) -> {[hex(a) for a in refs3[pc]]}")
    disasm_window(max(text_va, pc - 0x40), 72)

# --- Q4: data scan with base VAs -------------------------------------------
out("\n=== Q4 data-section scan (struct-base VAs) ===")
CODE_SECS = {"__text", "__stubs", "__stub_helper", "__unwind", "__unwind_info", "__eh_frame"}
for needle in (b"DeveloperModeStatus", b"com.apple.security.mac.amfi", b"DeveloperMode"):
    cva = find_cstr(needle)
    want: set[int] = set()
    if cva:
        want.add(cva)
        for chars in find_cfstrings(cva):
            want.update({chars - 16, chars})
    out(f"{needle.decode()}: targets {[hex(x) for x in sorted(want)]}")
    for s in m.sections:
        name = s.get("name", "")
        if name in CODE_SECS or name.startswith("__cfstring") or name == "__cstring":
            continue
        off = s.get("offset") or m.vm_to_off(s["addr"])
        blob = m.data[off:off + s["size"]]
        for j in range(0, len(blob) - 7, 8):
            q = struct.unpack_from("<Q", blob, j)[0]
            d = decode_ptr(q)
            if d in want:
                slot = s["addr"] + j
                out(f"    HIT {name} slot {slot:#x} -> {d:#x}")
                soff = m.vm_to_off(slot)
                for k in range(-4, 6):
                    qq = struct.unpack_from("<Q", m.data, soff + k * 8)[0]
                    dd = decode_ptr(qq)
                    note = ""
                    if 0x100000000 <= dd < 0x100400000:
                        t = cstr_at(dd) if not (dd & 0xF) else ""
                        if t and all(32 <= ord(c) < 127 for c in t):
                            note = f" cstr='{t}'"
                    out(f"        [{k:+d}] {qq:#018x} -> {dd:#x}{note}")

dest = pathlib.Path(__file__).resolve().parents[1] / "logs" / "gate72-out.txt"
dest.write_text("\n".join(L), encoding="utf-8", errors="replace")
print(f"\nSAVED {len(L)} lines -> {dest}")
