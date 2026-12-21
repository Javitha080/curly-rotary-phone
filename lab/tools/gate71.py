"""gate71 — lockdownd: data-section reference scan + control validation.

Answers the two open questions from gate70:
  Q1 was gate70's "0 code refs" a real zero or a broken scan?  -> CONTROL strings
     with known refs ('StartService', 'GetValue') must produce hits or the
     scanner itself is invalid.
  Q2 who references DeveloperModeStatus / amfi strings?          -> scan every
     non-code section for qwords that decode (low32 | 0x100000000) to a target
     VA: table-driven refs live in __DATA/__DATA_CONST/__const as raw slots.

Also probes the embedded service-name table hypothesis: full lockdown service
names ARE in this binary's __cstring (mobile_image_mounter @0x...), so their
cfstring/code/data refs show how the offer list is built.

Read-only. Evidence: lab/logs/gate71-out.txt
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

# strings to resolve: (label, cstring bytes)  None cstring => cfstring-only probe
PROBES: list[tuple[str, bytes]] = [
    # controls — known to be referenced; validates the scanner
    ("CTRL StartService", b"StartService"),
    ("CTRL GetValue", b"GetValue"),
    ("CTRL QueryType", b"QueryType"),
    # gate70 targets
    ("DeveloperModeStatus", b"DeveloperModeStatus"),
    ("sec.mac.amfi", b"com.apple.security.mac.amfi"),
    ("DeveloperMode", b"DeveloperMode"),
    ("amfi.lockdown(full)", b"com.apple.amfi.lockdown"),
    # embedded service names — offer-list hypothesis
    ("svc mobile_image_mounter(full)", b"com.apple.mobile.mobile_image_mounter"),
    ("svc installation_proxy(full)", b"com.apple.mobile.installation_proxy"),
    ("svc afc(full)", b"com.apple.afc"),
    ("svc diagnostics_relay(full)", b"com.apple.mobile.diagnostics_relay"),
    ("svc mobileactivationd(full)", b"com.apple.mobile.mobileactivationd"),
]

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


# --- resolve probes ---------------------------------------------------------
resolved: dict[str, dict] = {}
for label, needle in PROBES:
    va = find_cstr(needle)
    entry = {"cstr": va, "cf": []}
    if va is not None:
        entry["cf"] = [a for a, _ in find_cfstrings(va)]
    resolved[label] = entry
    out(f"=== {label}: cstr={va and hex(va)} cfstrings={[hex(a) for a in entry['cf']]}")

# --- Q1: code-ref scan with controls ---------------------------------------
all_code_addrs: set[int] = set()
for label, e in resolved.items():
    if e["cstr"] is not None:
        all_code_addrs.add(e["cstr"])
    all_code_addrs.update(e["cf"])

code_hits = scan_refs(all_code_addrs)
by_target: dict[int, list[int]] = {}
for pc, tgts in code_hits.items():
    for t in tgts:
        by_target.setdefault(t, []).append(pc)

out("\n--- Q1 code refs (controls validate the scan) ---")
for label, e in resolved.items():
    addrs = ([e["cstr"]] if e["cstr"] else []) + e["cf"]
    n = sum(len(by_target.get(a, [])) for a in addrs)
    verdict = ""
    if label.startswith("CTRL"):
        verdict = "  <- CONTROL" + (" OK" if n else "  *** ZERO: scan INVALID ***")
    out(f"  {label}: {n} code refs{verdict}")
    for a in addrs:
        for pc in sorted(by_target.get(a, [])):
            fn = enclose(pc)
            sym = m.symbol_at(fn) or m.symbol_at(pc) or "?"
            out(f"      {a:#x} <- {pc:#x} (fn {fn:#x} {sym})")

# --- Q2: data-section qword scan -------------------------------------------
CODE_SECS = {"__text", "__stubs", "__stub_helper", "__unwind", "__unwind_info", "__eh_frame"}
out("\n--- Q2 data-section qword refs (low32 | TEXT_BASE decode) ---")
for label, e in resolved.items():
    want: set[int] = set()
    if e["cstr"] is not None:
        want.add(e["cstr"])
    want.update(e["cf"])
    if not want:
        out(f"  {label}: no addresses to find")
        continue
    hits: list[tuple[str, int, int]] = []  # (section, slot_va, decoded)
    for s in m.sections:
        name = s.get("name", "")
        if name in CODE_SECS or name.startswith("__cfstring") or name == "__cstring":
            continue
        off = s.get("offset") or m.vm_to_off(s["addr"])
        blob = m.data[off:off + s["size"]]
        for i in range(0, len(blob) - 7, 8):
            q = struct.unpack_from("<Q", blob, i)[0]
            d = decode_ptr(q)
            if d in want:
                hits.append((name, s["addr"] + i, d))
    out(f"  {label}: {len(hits)} data refs")
    for name, slot, d in hits:
        out(f"      {name} slot {slot:#x} -> {d:#x}")
        # neighborhood: decode surrounding qwords for table context
        try:
            soff = m.vm_to_off(slot)
            neigh = []
            for j in range(-4, 6):
                qq = struct.unpack_from("<Q", m.data, soff + j * 8)[0]
                dd = decode_ptr(qq)
                sym = m.symbol_at(dd) if (dd & 0xFFFFFFFF) > 0x1000 else ""
                try:
                    txt = cf_txt(dd)
                except Exception:
                    txt = ""
                neigh.append(f"    [{j:+d}] {qq:#018x} -> {dd:#x} {sym} {txt}")
            out("\n".join(neigh))
        except Exception as exc:
            out(f"      (neighborhood failed: {exc})")

dest = pathlib.Path(__file__).resolve().parents[1] / "logs" / "gate71-out.txt"
dest.write_text("\n".join(L), encoding="utf-8", errors="replace")
print(f"\nSAVED {len(L)} lines -> {dest}")
