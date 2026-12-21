"""gate71b — verify the CFString struct-layout hypothesis for gate71's zero refs.

find_cfstrings records the VA of the *characters field* (isa+16). Code refs
(adrp+add) target the struct BASE (chars_va - 16). If true:
  qword[chars_va - 16] = isa (rebase into CFString class)
  qword[chars_va -  8] = flags
  qword[chars_va +  8] = length == len(cstring)

Prints the three words for each control + target, then re-runs the code-ref
scan with addrs expanded by {va-16, va, va+16} and reports per-string counts.
Read-only. Evidence: lab/logs/gate71b-out.txt
"""
from __future__ import annotations

import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\lockdownd"
)
TEXT_BASE = 0x100000000

PROBES = [
    ("CTRL StartService", b"StartService"),
    ("CTRL GetValue", b"GetValue"),
    ("CTRL QueryType", b"QueryType"),
    ("DeveloperModeStatus", b"DeveloperModeStatus"),
    ("sec.mac.amfi", b"com.apple.security.mac.amfi"),
    ("DeveloperMode", b"DeveloperMode"),
    ("svc installation_proxy", b"com.apple.mobile.installation_proxy"),
    ("svc afc", b"com.apple.afc"),
]

m = M.MachO(str(BIN))
text = next(s for s in m.sections if s["name"] == "__text")
text_va, text_size = text["addr"], text["size"]
text_off = text.get("offset") or m.vm_to_off(text_va)
text_bytes = m.data[text_off:text_off + text_size]
cstr_sec = next(s for s in m.sections if s["name"] == "__cstring")
cstr_va, cstr_off = cstr_sec["addr"], (cstr_sec.get("offset") or m.vm_to_off(cstr_sec["addr"]))
cstr_bytes = m.data[cstr_off:cstr_off + cstr_sec["size"]]

L: list[str] = []


def out(line: str = "") -> None:
    L.append(line)
    print(line)


def decode_ptr(val: int) -> int:
    return (val & 0xFFFFFFFF) | TEXT_BASE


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
                res.append(s["addr"] + i)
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


# --- layout verification ----------------------------------------------------
out("--- CFString struct layout check (chars-field hypothesis) ---")
for label, needle in PROBES:
    cva = find_cstr(needle)
    if cva is None:
        out(f"{label}: cstring NOT FOUND")
        continue
    for chars in find_cfstrings(cva):
        base = chars - 16
        isa, flags = struct.unpack_from("<QQ", m.data, m.vm_to_off(base))
        ln = struct.unpack_from("<Q", m.data, m.vm_to_off(chars + 8))[0]
        ok = "OK" if ln == len(needle) else "MISMATCH"
        out(f"{label}: chars={chars:#x} base={base:#x} isa={decode_ptr(isa):#x} "
            f"flags={flags:#x} len@+8={ln} want={len(needle)} [{ok}]")

# --- re-scan with expanded addrs -------------------------------------------
out("\n--- code refs with {cstr, chars, base, chars+16} ---")
all_addrs: set[int] = set()
per: dict[str, set[int]] = {}
for label, needle in PROBES:
    cva = find_cstr(needle)
    s: set[int] = set()
    if cva is not None:
        s.add(cva)
        for chars in find_cfstrings(cva):
            s.update({chars - 16, chars, chars + 16})
    per[label] = s
    all_addrs |= s

hits = scan_refs(all_addrs)
by_t: dict[int, list[int]] = {}
for pc, tgts in hits.items():
    for t in tgts:
        by_t.setdefault(t, []).append(pc)

for label, s in per.items():
    n = sum(len(by_t.get(a, [])) for a in s)
    tag = ""
    if label.startswith("CTRL"):
        tag = "  <- CONTROL" + (" OK" if n else " *** STILL ZERO ***")
    out(f"  {label}: {n} code refs{tag}")
    for a in sorted(s):
        for pc in sorted(by_t.get(a, [])):
            out(f"      {a:#x} <- {pc:#x}")

dest = pathlib.Path(__file__).resolve().parents[1] / "logs" / "gate71b-out.txt"
dest.write_text("\n".join(L), encoding="utf-8", errors="replace")
print(f"\nSAVED {len(L)} lines -> {dest}")
