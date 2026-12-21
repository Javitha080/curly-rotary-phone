#!/usr/bin/env python3
"""A1: resolve keys in _baa_rkproperties_from_data and walk callers upward."""
from __future__ import annotations

import pathlib
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))
import macho_tool as M  # noqa: E402
import fixups as F  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\mobileactivationd"
)
BASE = 0x100000000
MD = Cs(CS_ARCH_ARM64, CS_MODE_ARM)


def cstr(m: M.MachO, va: int, lim: int = 300) -> str:
    out = bytearray()
    for i in range(lim):
        b = m.read(va + i, 1)
        if not b or b[0] == 0:
            break
        out.append(b[0])
    return out.decode("utf-8", "replace")


def cfstring_from_slot(slot: int) -> tuple[int | None, str | None]:
    kind = F.slot(slot)
    if not kind or kind[0] not in ("rebase", "auth"):
        return None, None
    tgt = kind[1]
    return tgt, F.cfstring_at(tgt)


def section_text(m: M.MachO) -> tuple[int, bytes]:
    for s in m.sections:
        if s["name"] == "__text":
            return s["addr"], m.data[s["offset"]:s["offset"] + s["size"]]
    raise SystemExit("no __text")


def bl_xrefs(m: M.MachO, targets: set[int]) -> dict[int, list[int]]:
    tva, text = section_text(m)
    hits: dict[int, list[int]] = {t: [] for t in targets}
    for off in range(0, len(text) - 3, 4):
        w = struct.unpack_from("<I", text, off)[0]
        if (w & 0xFC000000) != 0x94000000:
            continue
        imm = w & 0x03FFFFFF
        if imm & 0x02000000:
            imm -= 0x04000000
        pc = tva + off
        tgt = pc + (imm << 2)
        if tgt in hits:
            hits[tgt].append(pc)
    return hits


def symname(m: M.MachO, va: int) -> str:
    return m.symbol_at(va) or "?"


def annotate_region(m: M.MachO, start: int, end: int) -> list[str]:
    pages: dict[str, int] = {}
    out: list[str] = []
    code = m.read(start, end - start)
    if not code:
        return out
    for ins in MD.disasm(code, start):
        mn, ops = ins.mnemonic, ins.op_str
        ann = ""
        if mn == "adrp":
            parts = [p.strip() for p in ops.split(",")]
            if len(parts) == 2:
                try:
                    pages[parts[0]] = int(parts[1].lstrip("#"), 16)
                except ValueError:
                    pass
        elif mn == "add":
            parts = [p.strip() for p in ops.split(",")]
            if len(parts) == 3 and parts[1] in pages:
                try:
                    tgt = pages[parts[1]] + int(parts[2].lstrip("#"), 16)
                    sy = m.sym_by_addr.get(tgt)
                    if sy:
                        ann = f"  ; sym {sy}"
                    else:
                        kn, cs = cfstring_from_slot(tgt)
                        if cs:
                            ann = f"  ; slot->CFSTR {cs!r}"
                        else:
                            sec = m.section_of(tgt)
                            if sec and ("__cstring" in sec or "__objc_methname" in sec):
                                s = cstr(m, tgt)
                                if s and all(32 <= ord(c) < 127 for c in s):
                                    ann = f"  ; cstr {s!r}"
                except ValueError:
                    pass
        elif mn in ("bl", "b") and ops.startswith("#0x"):
            try:
                tgt = int(ops.lstrip("#"), 16)
            except ValueError:
                tgt = None
            if tgt is not None:
                name = m.stub_name(tgt)
                sym = m.sym_by_addr.get(tgt)
                if name:
                    ann = f"  ; -> {name}"
                elif sym:
                    ann = f"  ; -> {sym}"
        out.append(f"0x{ins.address:010x}  {mn:8s} {ops}{ann}")
    return out


def key_table(m: M.MachO) -> list[dict]:
    """Pair each adrp+add+ldr slot with the following store to [x20,#imm]."""
    start, end = 0x10031fdf8, 0x1003208b4
    code = m.read(start, end - start)
    insns = list(MD.disasm(code, start))
    rows: list[dict] = []
    cur: dict | None = None
    pages: dict[str, int] = {}
    next_key_slot: int | None = None
    next_key_pc: int | None = None
    last_ldr_slot: int | None = None
    for ins in insns:
        mn, ops = ins.mnemonic, ins.op_str
        if mn == "adrp":
            parts = [p.strip() for p in ops.split(",")]
            if len(parts) == 2:
                try:
                    pages[parts[0]] = int(parts[1].lstrip("#"), 16)
                except ValueError:
                    pass
            last_ldr_slot = None
        elif mn == "add":
            parts = [p.strip() for p in ops.split(",")]
            last_ldr_slot = None
            if len(parts) == 3 and parts[1] in pages:
                try:
                    tgt = pages[parts[1]] + int(parts[2].lstrip("#"), 16)
                    if 0x1003d1e00 <= tgt <= 0x1003d2080:
                        next_key_slot = tgt
                        next_key_pc = ins.address
                except ValueError:
                    pass
        elif mn.startswith("ldr") and next_key_slot is not None and "[" in ops and "]" in ops:
            inside = ops[ops.index("[") + 1:ops.index("]")]
            parts = [p.strip() for p in inside.split(",")]
            # ldr x2, [x8] after add x8, page+off
            if len(parts) == 1 and next_key_slot is not None:
                slot = next_key_slot
                cfva, s = cfstring_from_slot(slot)
                cur = {
                    "load_ref_pc": next_key_pc,
                    "slot_va": slot,
                    "slot_sym": m.sym_by_addr.get(slot, ""),
                    "cfstruct_va": cfva,
                    "cfstring": s,
                    "lookup_pc": ins.address,
                }
                rows.append(cur)
                next_key_slot = None
                next_key_pc = None
        elif mn == "bl" and ops.startswith("#0x") and cur is not None:
            tgt = int(ops.lstrip("#"), 16)
            nm = m.stub_name(tgt) or m.sym_by_addr.get(tgt)
            if nm in ("_isNSData", "_isNSString", "_isNSNumber", "_isNSArray", "_isNSDictionary"):
                cur["type_helper"] = nm
                cur["type_helper_pc"] = ins.address
            elif nm == "_objc_msgSend$objectForKeyedSubscript":
                cur["lookup_pc"] = ins.address
            elif nm == "_objc_msgSend$dataWithPropertyList:format:options:error:":
                cur["note"] = "plist"
        elif mn == "str" and cur is not None and ops.startswith("x0, [x20"):
            # extract #imm
            if ", #" in ops:
                try:
                    imm = int(ops.split(", #")[1].rstrip("]"), 16)
                    cur["store_pc"] = ins.address
                    cur["store_off"] = imm
                except ValueError:
                    pass
    return rows


def dump_key_rows(rows: list[dict]) -> None:
    print("== key lookups in 0x10031fdf8 (_baa_rkproperties_from_data) ==")
    for r in rows:
        print(
            f"ref 0x{r['load_ref_pc']:x} slot 0x{r['slot_va']:x} "
            f"({r['slot_sym'] or '?'}) -> cf 0x{(r['cfstruct_va'] or 0):x} "
            f"{r['cfstring']!r} type={r.get('type_helper','?')} "
            f"store_off={r.get('store_off')} store_pc=0x{r.get('store_pc',0):x}"
        )


def main() -> int:
    m = M.MachO(str(BIN))
    print(f"binary {BIN} size {len(m.data)}")
    rows = key_table(m)
    dump_key_rows(rows)
    print("\n-- four contiguous +0x50..+0x68 rows --")
    for r in rows:
        if r.get("store_off") in (0x50, 0x58, 0x60, 0x68):
            print(
                f"+0x{r['store_off']:02x}: key={r['cfstring']!r} "
                f"slot=0x{r['slot_va']:x} sym={r['slot_sym']} "
                f"ref=0x{r['load_ref_pc']:x} store=0x{r['store_pc']:x} "
                f"type={r.get('type_helper')}@{r.get('type_helper_pc',0):#x}"
            )

    targets = {
        0x10031fdf8: "baa_rkproperties_from_data",
        0x100320b6c: "udid_from_rkproperties_data",
        0x100320c30: "baa_request_create_with_body",
        0x100320eec: "createActivationRequest",
    }
    xr = bl_xrefs(m, set(targets))
    print("\n== direct BL xrefs ==")
    for t, name in targets.items():
        print(f"{name} 0x{t:x}: " + ", ".join(f"0x{p:x} in {symname(m, p)}" for p in xr[t]))

    for t, name in targets.items():
        for p in xr[t]:
            print(f"\n-- caller context around 0x{p:x} ({name}) --")
            start = (p - 0x40) & ~0x3
            # disassemble a small window ending before/after call
            for ln in annotate_region(m, start, p + 0x60):
                print(ln)

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
