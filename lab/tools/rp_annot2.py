"""Annotate an arm64e Mach-O range: selector stubs (incl. braa/arm64e), import stubs, cstrings, cfstrings.

usage: py rp_annot2.py <macho> <start_hex> <end_hex> [out]
"""
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, "lab/tools")
from macho_tool import MachO  # noqa: E402
import rp_selres  # noqa: E402

BASE = 0x100000000


def resolve_const(m, a):
    sec = m.section_of(a) or ""
    if "__cfstring" in sec:
        raw = m.read(a, 32)
        if raw and len(raw) == 32:
            ptr = struct.unpack_from("<Q", raw, 16)[0]
            ln = struct.unpack_from("<Q", raw, 24)[0]
            t = BASE + (ptr & 0x7FFFFFFFFFF)
            b = m.read(t, min(ln, 400)) if ln else None
            if b:
                try:
                    return f"CFSTR {b.decode('utf-8')!r}"
                except UnicodeDecodeError:
                    pass
    if "__cstring" in sec or "__objc_methname" in sec or "__objc_classname" in sec:
        b = m.read(a, 300)
        if b:
            z = b.find(b"\x00")
            if z > 0:
                try:
                    s = b[:z].decode("utf-8")
                    if all(32 <= ord(c) < 127 for c in s):
                        return f"str {s!r}"
                except UnicodeDecodeError:
                    pass
    return None


def main():
    path, start, end = sys.argv[1], int(sys.argv[2], 16), int(sys.argv[3], 16)
    m = MachO(path)
    d, secs = rp_selres.load(path)

    # Build selector stub map by scanning __objc_stubs (stride 8 and 16).
    selmap = {}
    for s in secs:
        if s.name == "__objc_stubs":
            for a in range(s.addr, s.addr + s.size, 8):
                nm = rp_selres.resolve_sel_stub(d, secs, a)
                if nm:
                    selmap[a] = nm

    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.skipdata = True
    code = m.read(start, end - start)
    pages = {}
    out = []
    for insn in md.disasm(code, start):
        mn, ops = insn.mnemonic, insn.op_str
        ann = ""
        if mn == "adrp":
            parts = [p.strip() for p in ops.split(",")]
            if len(parts) == 2 and parts[1].startswith("#"):
                try:
                    pages[parts[0]] = int(parts[1][1:], 16)
                except ValueError:
                    pass
        elif mn in ("add", "ldr"):
            if mn == "ldr" and "[" in ops:
                inside = ops[ops.index("[") + 1:ops.index("]")]
                parts = [p.strip() for p in inside.split(",")]
                if len(parts) == 2 and parts[0] in pages:
                    try:
                        imm = int(parts[1].lstrip("#"), 0)
                        tgt = pages[parts[0]] + imm
                        r = resolve_const(m, tgt)
                        if r:
                            ann = f"  ; {r}"
                    except ValueError:
                        pass
            elif mn == "add":
                parts = [p.strip() for p in ops.split(",")]
                if len(parts) == 3 and parts[1] in pages and parts[2].startswith("#"):
                    try:
                        tgt = pages[parts[1]] + int(parts[2].lstrip("#"), 0)
                        r = resolve_const(m, tgt)
                        if r:
                            ann = f"  ; {r}"
                    except ValueError:
                        pass
        elif mn in ("bl", "b") and ops.startswith("#0x"):
            try:
                tgt = int(ops.lstrip("#"), 16)
            except ValueError:
                tgt = 0
            if tgt:
                if tgt in selmap:
                    ann = f"  ; [sel {selmap[tgt]}]"
                else:
                    nm = m.stub_name(tgt)
                    if nm:
                        ann = f"  ; -> {nm}"
        out.append(f"0x{insn.address:010x}  {mn:8s} {ops}{ann}")
    text = "\n".join(out) + "\n"
    if len(sys.argv) > 4:
        open(sys.argv[4], "w").write(text)
        print(f"{len(out)} insns -> {sys.argv[4]}")
    else:
        print(text, end="")


if __name__ == "__main__":
    main()
