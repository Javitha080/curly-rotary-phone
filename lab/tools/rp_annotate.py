"""Annotate a range of an arm64e Mach-O with objc selector stubs, auth stubs, cfstrings/cstrings.

usage: py rp_annotate.py <macho> <start_hex> <end_hex> [out]
"""
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

sys.path.insert(0, "lab/tools")
from macho_tool import MachO  # noqa: E402

BASE = 0x100000000


def cstr_at(m, a, lim=400):
    b = m.read(a, lim)
    if not b:
        return None
    z = b.find(b"\x00")
    if z < 0:
        z = len(b)
    try:
        s = b[:z].decode("utf-8")
    except UnicodeDecodeError:
        return None
    return s if s and all(32 <= ord(c) < 127 for c in s) else None


def sel_stub(m, a):
    code = m.read(a, 8)
    if not code or len(code) < 8:
        return None
    w0, w1 = struct.unpack("<II", code)
    if (w0 & 0x9F000000) != 0x90000000:
        return None
    rd0 = w0 & 0x1F
    imm = (((w0 >> 5) & 0x7FFFF) << 2) | ((w0 >> 29) & 3)
    if imm & (1 << 20):
        imm -= 1 << 21
    page = (a & ~0xFFF) + (imm << 12)
    slot = None
    if (w1 & 0xFFC00000) == 0xF9400000 and ((w1 >> 5) & 0x1F) == rd0 and (w1 & 0x1F) == rd0:
        slot = page + ((w1 >> 10) & 0xFFF) * 8
    elif (w1 & 0xFF800000) == 0x91000000 and ((w1 >> 5) & 0x1F) == rd0 and (w1 & 0x1F) == rd0:
        imm12 = (w1 >> 10) & 0xFFF
        if (w1 >> 22) & 1:
            imm12 <<= 12
        slot = page + imm12
    if slot is None:
        return None
    raw = m.read(slot, 8)
    if not raw or len(raw) < 8:
        return None
    q = struct.unpack("<Q", raw)[0]
    tgt = BASE + (q & 0xFFFFFFFFF)
    st = m.section_of(tgt) or ""
    if "objc_methname" in st or "cstring" in st:
        return cstr_at(m, tgt, 200)
    return None


def resolve_bl(m, tgt, cache):
    if tgt in cache:
        return cache[tgt]
    sec = m.section_of(tgt) or ""
    out = None
    if "__objc_stubs" in sec:
        s = sel_stub(m, tgt)
        if s:
            out = f"[sel {s}]"
    elif "stubs" in sec:
        n = m.stub_name(tgt)
        if n:
            out = n
    cache[tgt] = out
    return out


def resolve_const(m, a):
    sec = m.section_of(a) or ""
    if "__cfstring" in sec:
        raw = m.read(a, 32)
        if raw and len(raw) == 32:
            ptr = struct.unpack_from("<Q", raw, 16)[0]
            ln = struct.unpack_from("<Q", raw, 24)[0]
            t = BASE + (ptr & 0x7FFFFFFFFFF)
            s = cstr_at(m, t, min(ln, 400)) if ln else None
            if s:
                return f"CFSTR {s!r}"
    if "__cstring" in sec or "__objc_methname" in sec or "__objc_classname" in sec:
        s = cstr_at(m, a, 300)
        if s:
            return f"str {s!r}"
    return None


def main(argv):
    path, start, end = argv[1], int(argv[2], 16), int(argv[3], 16)
    m = MachO(path)
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    md.skipdata = True
    code = m.read(start, end - start)
    pages = {}
    blcache = {}
    lines = []
    for insn in md.disasm(code, start):
        mn, ops = insn.mnemonic, insn.op_str
        ann = ""
        if mn == "adrp":
            parts = [p.strip() for p in ops.split(",")]
            if len(parts) == 2:
                try:
                    pages[parts[0]] = int(parts[1].lstrip("#"), 16)
                except ValueError:
                    pass
        elif mn in ("add", "ldr"):
            if mn == "ldr" and "[" in ops:
                inside = ops[ops.index("[") + 1:ops.index("]")]
                parts = [p.strip() for p in inside.split(",")]
                if parts and parts[0] in pages and len(parts) == 2:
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
                if len(parts) == 3 and parts[1] in pages:
                    try:
                        imm = int(parts[2].lstrip("#"), 0)
                        tgt = pages[parts[1]] + imm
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
                nm = resolve_bl(m, tgt, blcache)
                if nm:
                    ann = f"  ; -> {nm}"
        lines.append(f"0x{insn.address:010x}  {mn:8s} {ops}{ann}")
    out = "\n".join(lines) + "\n"
    if len(argv) > 4:
        open(argv[4], "w").write(out)
        print(f"{len(lines)} insns -> {argv[4]}")
    else:
        print(out, end="")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
