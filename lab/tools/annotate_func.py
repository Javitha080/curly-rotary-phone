#!/usr/bin/env python3
"""Disassemble a function region with CFString/cstring and stub annotations.

usage: python annotate_func.py 0x1003292c4 0x100329f34 [out.asm]
"""
import os
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import macho_tool as M

HERE = os.path.dirname(os.path.abspath(__file__))
BIN = os.environ.get("MAD_BIN") or os.path.join(HERE, "..", "pulled", "ipsw-24B156", "mobileactivationd")
BASE = 0x100000000


def cstr_at(m, a, lim=512):
    out = bytearray()
    for i in range(lim):
        b = m.read(a + i, 1)
        if not b or b[0] == 0:
            break
        out += b
    return out.decode("utf-8", "replace")


def resolve_const(m, a):
    sec = m.section_of(a) or ""
    if "__cfstring" in sec:
        raw = m.read(a, 32)
        if not raw or len(raw) < 32:
            return None
        ptr = struct.unpack_from("<Q", raw, 16)[0]
        ln = struct.unpack_from("<Q", raw, 24)[0]
        t = BASE + (ptr & 0x7FFFFFFFFFF)
        if 0 < ln < 512 and m.vm_to_off(t) is not None:
            return f"CFSTR {cstr_at(m, t, ln)!r}"
    if "__cstring" in sec or "__objc_methname" in sec or "__objc_classname" in sec:
        s = cstr_at(m, a, 200)
        if s and all(32 <= ord(c) < 127 for c in s):
            return f"cstr {s!r}"
    if "__objc_intobj" in sec:
        raw = m.read(a, 32)
        if raw:
            # NSNumber tagged/constant: dump the 8-byte payload after isa
            return "intobj " + raw[:32].hex()
    return None


def main(argv):
    start = int(argv[1], 16)
    end = int(argv[2], 16)
    m = M.MachO(BIN)
    code = m.read(start, end - start)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.detail = False
    pages = {}
    lines = []
    for insn in md.disasm(code, start):
        mn = insn.mnemonic
        ops = insn.op_str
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
                    imm = int(parts[2].lstrip("#"), 16)
                    tgt = pages[parts[1]] + imm
                    r = resolve_const(m, tgt)
                    if r:
                        ann = f"  ; {r}"
                except ValueError:
                    pass
        elif mn.startswith("ldr"):
            if "[" in ops and "]" in ops:
                inside = ops[ops.index("[") + 1:ops.index("]")]
                parts = [p.strip() for p in inside.split(",")]
                if parts and parts[0] in pages and len(parts) == 2:
                    try:
                        imm = int(parts[1].lstrip("#"), 16)
                        tgt = pages[parts[0]] + imm
                        r = resolve_const(m, tgt)
                        if r:
                            ann = f"  ; {r}"
                    except ValueError:
                        pass
        elif mn in ("bl", "b") and ops.startswith("#0x"):
            try:
                tgt = int(ops.lstrip("#"), 16)
            except ValueError:
                tgt = None
            if tgt is not None:
                name = m.stub_name(tgt) if m.section_of(tgt) and "stub" in (m.section_of(tgt) or "") else None
                if name:
                    ann = f"  ; -> {name}"
        lines.append(f"0x{insn.address:010x}  {insn.bytes.hex():10s} {mn:8s} {ops}{ann}")
    out = "\n".join(lines) + "\n"
    if len(argv) > 3:
        with open(argv[3], "w") as f:
            f.write(out)
        print(f"{len(lines)} insns -> {argv[3]}")
    else:
        print(out)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
