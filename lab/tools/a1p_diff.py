#!/usr/bin/env python3
"""Semantic function diff between mobileactivationd 24B156 and 27.3 (24C69).

usage: python a1p_diff.py <bin27> <funcname> [<funcname> ...]
   or: python a1p_diff.py <bin27> --all-resized
   or: python a1p_diff.py <bin27> --all
   or: python a1p_diff.py <bin27> --all-changed

Normalises branch targets to function-relative labels or symbol/stub names and
normalises adrp(+add/ldr) data references to CFString/cstring/symbol names so
that pure address shifts do not show up as differences.

Each binary is decoded with its own chained-fixups table (fixups2.Fixups).
"""
from __future__ import annotations

import difflib
import os
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M  # noqa: E402
import fixups2 as FX  # noqa: E402
import a1p_funcs as A  # noqa: E402

BIN27 = r"D:\Pentesting\rea\tmp\opencode\ipsw273\24C69__iPhone13,2_3\usr\libexec\mobileactivationd"
MD = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

CSTR_SECTIONS = ("__cstring", "__objc_methname", "__oslogstring")
DATA_SECTIONS = ("__DATA", "__DATA_CONST", "__AUTH", "__AUTH_CONST", "__got",
                 "__auth_got", "__la_symbol_ptr", "__nl_symbol_ptr", "__const",
                 "__cfstring", "__objc")


def cstr(m: M.MachO, va: int, lim: int = 200) -> str | None:
    sec = m.section_of(va)
    if not sec or not any(k in sec for k in CSTR_SECTIONS):
        return None
    out = bytearray()
    for i in range(lim):
        b = m.read(va + i, 1)
        if not b or b[0] == 0:
            break
        if not (32 <= b[0] < 127 or b[0] in (9, 10)):
            return None
        out.append(b[0])
    return out.decode("utf-8", "replace") if out else None


def describe_va(m: M.MachO, fx: FX.Fixups, va: int) -> str:
    sy = m.sym_by_addr.get(va)
    if sy:
        return f"sym:{sy}"
    sec = m.section_of(va) or ""
    if any(k in sec for k in CSTR_SECTIONS):
        cs = cstr(m, va)
        if cs is not None:
            return f"cstr:{cs!r}"
    s = None
    try:
        s = fx.cfstring_at(va)
    except Exception:
        s = None
    if s is not None:
        return f"cf:{s!r}"
    if any(k in sec for k in DATA_SECTIONS):
        try:
            info = fx.slot(va)
        except Exception:
            info = None
        if info:
            kind, tgt = info[0], info[1]
            if kind in ("rebase", "auth") and isinstance(tgt, int):
                s = None
                try:
                    s = fx.cfstring_at(tgt)
                except Exception:
                    s = None
                if s is not None:
                    return f"slot_cf:{s!r}"
                nsy = m.sym_by_addr.get(tgt)
                if nsy:
                    return f"slot_sym:{nsy}"
                ts = cstr(m, tgt)
                if ts is not None:
                    return f"slot_cstr:{ts!r}"
                b = m.read(tgt, 8)
                return f"slot_data:{b.hex() if b else '?'}"
            if kind == "bind":
                return f"slot_bind:{tgt}"
            return f"slot:{kind}:{tgt}"
    cs = cstr(m, va)
    if cs is not None:
        return f"cstr:{cs!r}"
    return f"data:{sec or '?'}@{va:#x}"


def _reg_written(mn: str, parts: list[str]) -> list[str]:
    """Return registers written by this instruction (for stale reg tracking)."""
    if not parts:
        return []
    if mn in ("adrp",):
        return [parts[0]]
    if mn == "b" or mn.startswith(("b.", "bl", "cbz", "cbnz", "tbz", "tbnz", "br",
                                    "ret", "nop", "cmp", "cmn", "tst", "svc",
                                    "dmb", "dsb", "isb", "pac", "aut", "hint",
                                    "yield", "udf", "prfm", "st")):
        return []
    out = []
    if mn in ("ldp", "ldpsw") or mn.startswith("ldp"):
        for p in parts[:2]:
            if p:
                out.append(p)
        return out
    first = parts[0]
    if first and "[" not in first and first not in ("sp", "xzr", "wzr"):
        out.append(first)
    return out


def norm_func(m: M.MachO, fx: FX.Fixups, va: int, size: int) -> list[tuple[int, str]]:
    code = m.read(va, size)
    end = va + size
    regs: dict[str, int] = {}
    out: list[tuple[int, str]] = []
    for ins in MD.disasm(code or b"", va):
        mn, ops = ins.mnemonic, ins.op_str
        parts = [p.strip() for p in ops.split(",")] if ops else []
        if mn == "adrp" and len(parts) == 2:
            try:
                page = int(parts[1].lstrip("#"), 16)
            except ValueError:
                page = None
            if page is not None:
                regs[parts[0]] = page
            out.append((ins.address, f"adrp {parts[0]}"))
            continue
        if mn in ("bl", "blr"):
            # callee clobbers caller-saved regs only (x0-x18, x30); x19-x28 survive
            for r in list(regs):
                if r in ("x30", "lr") or (r[0] in "xw" and r[1:].isdigit() and int(r[1:]) <= 18):
                    del regs[r]
        if mn in ("bl", "b") and parts and parts[0].startswith("#0x"):
            try:
                tgt = int(parts[0].lstrip("#"), 16)
            except ValueError:
                out.append((ins.address, f"{mn} {ops}"))
                continue
            if va <= tgt < end:
                out.append((ins.address, f"{mn} L+0x{tgt - va:x}"))
            else:
                name = m.stub_name(tgt) or m.sym_by_addr.get(tgt)
                if name:
                    out.append((ins.address, f"{mn} sym:{name}"))
                else:
                    out.append((ins.address, f"{mn} ext:{tgt:#x}"))
            continue
        # conditional branches / cbz / tbz: normalise target if literal
        last = parts[-1] if parts else ""
        if mn not in ("bl", "b") and last.startswith("#0x") and any(
            mn.startswith(p) for p in ("b.", "cbz", "cbnz", "tbz", "tbnz")
        ):
            try:
                tgt = int(last.lstrip("#"), 16)
            except ValueError:
                tgt = None
            if tgt is not None:
                if va <= tgt < end:
                    newlast = f"L+0x{tgt - va:x}"
                else:
                    name = m.sym_by_addr.get(tgt)
                    newlast = f"sym:{name}" if name else f"ext:{tgt:#x}"
                ops2 = ",".join(parts[:-1] + [newlast])
                out.append((ins.address, f"{mn} {ops2}"))
                continue
        # add/sub reg, reg, #imm with known register value
        if mn in ("add", "sub") and len(parts) == 3 and parts[2].startswith("#"):
            base = regs.get(parts[1])
            if base is not None:
                try:
                    imm = int(parts[2].lstrip("#"), 16)
                except ValueError:
                    imm = None
                if imm is not None:
                    tgt = base + imm if mn == "add" else base - imm
                    regs[parts[0]] = tgt
                    out.append((ins.address, f"{mn} {parts[0]}, {parts[1]}, {describe_va(m, fx, tgt)}"))
                    continue
        # ldr/str reg, [regN, #imm] with known register value
        if mn.startswith(("ldr", "str")) and len(parts) >= 2 and "[" in parts[1]:
            base_reg = parts[1][1:].split("]")[0].split(",")[0].strip()
            base = regs.get(base_reg)
            if base is not None:
                imm = 0
                after = parts[1].split(",")[1:] + parts[2:]
                if after:
                    try:
                        imm = int(after[0].strip().rstrip("]").lstrip("#"), 16)
                    except ValueError:
                        imm = 0
                tgt = base + imm
                desc = describe_va(m, fx, tgt)
                rest = ",".join(after[1:]) if len(after) > 1 else ""
                out.append((ins.address, f"{mn} {parts[0]}, [{desc}]" + (f",{rest}" if rest else "")))
                if mn.startswith("ldr"):
                    regs.pop(parts[0], None)
                continue
        for r in _reg_written(mn, parts):
            regs.pop(r, None)
        out.append((ins.address, f"{mn} {ops}".strip()))
    return out


def diff_func(name: str, m24: M.MachO, fx24: FX.Fixups, m27: M.MachO, fx27: FX.Fixups,
              f24: dict, f27: dict) -> bool:
    a, b = f24.get(name), f27.get(name)
    if not a or not b:
        print(f"### {name}: 24={'yes' if a else 'no'} 27={'yes' if b else 'no'}")
        return False
    n24 = norm_func(m24, fx24, a["va"], a["size"])
    n27 = norm_func(m27, fx27, b["va"], b["size"])
    s24 = [x[1] for x in n24]
    s27 = [x[1] for x in n27]
    if s24 == s27:
        print(f"### {name}: IDENTICAL (normalised)  24@{a['va']:#x} 27@{b['va']:#x}")
        return False
    print(f"### {name}: DIFF  24@{a['va']:#x} sz={a['size']:#x}  27@{b['va']:#x} sz={b['size']:#x}")
    sm = difflib.SequenceMatcher(None, s24, s27, autojunk=False)
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag == "equal":
            continue
        for k in range(i1, i2):
            print(f"  - 24 {n24[k][0]:#x}: {s24[k]}")
        for k in range(j1, j2):
            print(f"  + 27 {n27[k][0]:#x}: {s27[k]}")
    return True


def main(argv):
    if len(argv) < 3:
        print(__doc__)
        return 2
    b27 = argv[1] if argv[1] != "-" else BIN27
    m24 = M.MachO(A.BIN24)
    m27 = M.MachO(b27)
    fx24 = FX.Fixups(A.BIN24)
    fx27 = FX.Fixups(b27)
    f24, f27 = A.funcs(m24), A.funcs(m27)
    names = argv[2:]
    if names == ["--all-resized"]:
        names = sorted(n for n in set(f24) & set(f27) if f24[n]["size"] != f27[n]["size"])
    elif names == ["--all"]:
        names = sorted(set(f24) | set(f27))
    elif names == ["--all-changed"]:
        names = sorted(set(f24) & set(f27))
    ndiff = 0
    for n in names:
        if diff_func(n, m24, fx24, m27, fx27, f24, f27):
            ndiff += 1
    if len(names) > 5:
        print(f"### summary: {ndiff} differing / {len(names)} compared")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
