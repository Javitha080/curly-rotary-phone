"""(1) lockdownd listen socket: dump 0x1000041c0..0x100004460
        (socket/bind/listen + sockaddr construction) -> family + port/path.
    (2) handle_set_value call sites 0x100027414 and 0x100027630:
        0x70 before each -> what x0 (ctx) is, and any str to [xN,#0x30]
        in the ctx-building code (field +0x30 identification).
"""
from __future__ import annotations
import pathlib, struct, sys
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M
import capstone

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\lockdownd")
m = M.MachO(str(BIN))
data = m.data
TEXT = 0x100000000
md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)

def qword(va):
    return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]

def dec(v):
    return (v & 0xFFFFFFFF) | TEXT

def read_cstr(va, limit=300):
    try:
        off = m.vm_to_off(va)
        end = data.index(b"\x00", off)
        return data[off:end][:limit].decode("utf-8", "replace")
    except Exception:
        return ""

def cfstr(cva):
    try:
        ptr = dec(qword(cva + 16)); ln = qword(cva + 24)
        if 0 < ln < 600:
            s = read_cstr(ptr, int(ln))
            if s and all(32 <= ord(c) < 127 for c in s): return s
    except Exception: pass
    return ""

def stub(va):
    try:
        n = m.stub_name(va)
        return n if isinstance(n, str) else None
    except Exception:
        return None

def dump(start, end, title):
    print(f"\n=== {title} {start:#x}-{end:#x} ===")
    regs = {}
    off0 = m.vm_to_off(start)
    for insn in md.disasm(data[off0:off0 + (end - start)], start):
        ann = ""
        p = insn.op_str.split(", ")
        if insn.mnemonic == "adrp":
            try: regs[p[0]] = int(p[1].lstrip("#"), 16)
            except Exception: pass
        elif insn.mnemonic == "add" and len(p) >= 3 and p[0] == p[1] and p[2].startswith("#"):
            try:
                base = regs.get(p[1])
                if base is not None:
                    imm = p[2][1:]
                    v = base + (int(imm, 16) if imm[:2] == "0x" else int(imm))
                    regs[p[0]] = v
                    s = cfstr(v) or read_cstr(v)
                    if s and all(32 <= ord(c) < 127 for c in s):
                        ann = f"  ; {s!r}"
            except Exception: pass
        elif insn.mnemonic in ("str", "stur", "stp") and "[#" in insn.op_str:
            try:
                mem = insn.op_str[insn.op_str.index("[") + 1:insn.op_str.index("]")]
                if ", #" in mem:
                    rn, is_ = mem.split(", #")
                    imm = int(is_, 16) if is_[:2] == "0x" else int(is_)
                    if imm == 0x30: ann = "  ; <<< STORE +0x30"
                    elif imm in (0x10, 0x18, 0x38, 0x40): ann = f"  ; store +{imm:#x}"
            except Exception: pass
        elif insn.mnemonic == "mov" and len(p) >= 2 and p[1].startswith("#"):
            try:
                val = int(p[1][1:], 0)
                if p[0].startswith("w"):
                    if val in (1, 2, 0x1e, 0x1c): ann = f"  ; family? {val}"
                    elif 1024 <= val <= 65535: ann = f"  ; port-ish {val} (be {val>>8}.{val&0xff})"
                    elif val in (0x10, 0x1c, 0x6c, 0x100): ann = f"  ; len? {val}"
            except Exception: pass
        elif insn.mnemonic == "bl":
            nm = stub(int(insn.op_str.lstrip("#"), 16))
            if nm: ann = f"  ; {nm}"
        mark = " <<<<" if insn.mnemonic in ("b", "b.eq", "b.ne", "cbz", "cbnz", "tbz", "tbnz", "ret", "retab") else ""
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}{mark}")

dump(0x1000041C0, 0x100004460, "listen socket setup")
dump(0x1000273A0, 0x100027440, "around set_value caller #1 0x100027414")
dump(0x1000275C0, 0x100027650, "around set_value caller #2 0x100027630")
