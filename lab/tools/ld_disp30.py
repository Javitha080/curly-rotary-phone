"""(1) Identify [x19+0x30] in handle_set_value: find the dispatcher
        (0x100026bdc) and the call site of handle_set_value (0x10001daa4),
        dump struct field stores (str/strh/stur to [xN,#0x30]) in the
        dispatcher + accept-loop struct build (sp+0x20 base).
    (2) Complete the accept-loop type map: dump 0x100025638..0x100025790
        (wireless path tail, unsafe handler 0x100025754, conn build).
    (3) Find lockdownd's LISTEN socket: scan for BL to _socket/_bind/_listen
        (underscore-aware), dump sockaddr construction around bind.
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
        elif insn.mnemonic in ("ldr", "ldur", "str", "stur") and "[#" in insn.op_str:
            try:
                mem = insn.op_str[insn.op_str.index("[") + 1:insn.op_str.index("]")]
                if ", #" in mem:
                    rn, is_ = mem.split(", #")
                    imm = int(is_, 16) if is_[:2] == "0x" else int(is_)
                    if imm == 0x30:
                        ann = "  ; <<< FIELD +0x30"
                    elif insn.mnemonic in ("str", "stur") and imm in (0x18, 0x10, 0x38, 0x50, 0x58):
                        ann = f"  ; field +{imm:#x}"
            except Exception: pass
        elif insn.mnemonic == "bl":
            nm = stub(int(insn.op_str.lstrip("#"), 16))
            if nm: ann = f"  ; {nm}"
        mark = " <<<<" if insn.mnemonic in ("b", "b.eq", "b.ne", "cbz", "cbnz", "tbz", "tbnz", "ret", "retab") else ""
        print(f"  {insn.address:#x}  {insn.mnemonic}\t{insn.op_str}{ann}{mark}")

# ---- (1) call sites of handle_set_value (0x10001daa4) ----
print("=== BL callers of handle_set_value 0x10001daa4 ===")
for off in range(0, min(0xC0000, len(data) - 3), 4):
    w = struct.unpack_from("<I", data, off)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000: imm -= 0x4000000
        if TEXT + off + (imm << 2) == 0x10001DAA4:
            print(f"  caller {TEXT + off:#x}")

# ---- (2) dispatcher 0x100026bdc: field stores ----
dump(0x100026BDC, 0x100026D40, "dispatcher front (field stores)")

# ---- (3) accept-loop tail: type map completion ----
dump(0x100025638, 0x100025790, "accept loop tail (wireless/unsafe/conn build)")

# ---- (4) socket/bind/listen scan, underscore-aware ----
print("\n=== socket api call sites (whole text) ===")
want = {"_socket", "_bind", "_listen", "_setsockopt", "_connect"}
for off in range(0, min(0xC0000, len(data) - 3), 4):
    w = struct.unpack_from("<I", data, off)[0]
    if (w & 0xFC000000) == 0x94000000:
        imm = w & 0x3FFFFFF
        if imm & 0x2000000: imm -= 0x4000000
        nm = stub(TEXT + off + (imm << 2))
        if nm in want:
            print(f"  {TEXT + off:#x}  bl {nm}")
