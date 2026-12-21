"""Trace register simulation for one call site."""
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
data = m.data
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
md.skipdata = True

cstr_sec = next(s for s in m.sections if s["name"] == "__cstring")
cstr_va = cstr_sec["addr"]
cstr_off = cstr_sec.get("offset") or m.vm_to_off(cstr_va)


def read_cstr(va):
    if not (cstr_va <= va < cstr_va + cstr_sec["size"]):
        return ""
    i = va - cstr_va
    try:
        end = data.index(b"\x00", cstr_off + i)
    except ValueError:
        return ""
    return data[cstr_off + i:end].decode("utf-8", "replace")


def dec(v):
    return (v & 0xFFFFFFFF) | TEXT_BASE


def cfstr_at(va):
    try:
        off = m.vm_to_off(va)
        isa, flags, ptr, ln = struct.unpack_from("<QQQQ", data, off)
        if flags in (0x7C8, 0x7C0, 0x7CC) and 0 < ln < 400:
            return read_cstr(dec(ptr))
    except Exception:
        return None
    return None


pc = 0x1000116DC
start = pc - 0x40
off = m.vm_to_off(start)
blob = data[off:off + (pc - start) + 4]
insns = list(md.disasm(blob, start))
regs = {}
for ins in insns:
    if ins.address == pc:
        break
    mn, op = ins.mnemonic, ins.op_str
    note = ""
    if mn == "adrp":
        rd = op.split(",")[0].strip()
        tgt = int(op.split(", ")[1].lstrip("#"), 16)
        regs[rd] = tgt
        note = f" -> {rd}={tgt:#x}"
    elif mn == "add":
        parts = [p.strip() for p in op.split(",")]
        if len(parts) == 3:
            rd, rn, imm = parts
            base = regs.get(rn)
            if isinstance(base, int) and imm.startswith("#"):
                v = int(imm[1:], 16) if "0x" in imm else int(imm)
                sh = ", lsl #12" in op
                regs[rd] = base + (v << 12 if sh else v)
                note = f" -> {rd}={regs[rd]:#x}"
    elif mn == "ldr":
        parts = [p.strip() for p in op.split(",")]
        rd = parts[0]
        mem = ",".join(parts[1:])
        inner = mem.strip("[] ")
        if "," in inner:
            b, imm_s = [x.strip() for x in inner.split(",", 1)]
        else:
            b, imm_s = inner, "#0"
        base = regs.get(b)
        note = f" base={b}={base!r}"
        if isinstance(base, int):
            imm = int(imm_s[1:], 16) if imm_s.startswith("#0x") else (int(imm_s[1:]) if imm_s.startswith("#") else 0)
            addr = base + imm
            try:
                o = m.vm_to_off(addr)
                v = struct.unpack_from("<Q", data, o)[0]
                d = dec(v)
                s = cfstr_at(d)
                regs[rd] = f'"{s}"' if s else d
                note += f" addr={addr:#x} -> {regs[rd]!r}"
            except Exception as e:
                note += f" FAIL {e}"
        else:
            regs.pop(rd, None)
    elif mn == "mov":
        parts = [p.strip() for p in op.split(",")]
        if len(parts) == 2:
            rd, val = parts
            if val == "#0":
                regs[rd] = "NULL"
            elif val.startswith("#"):
                regs[rd] = val
            else:
                regs[rd] = regs.get(val)
                note = f" -> {rd}={regs[rd]!r}"
    elif mn == "bl":
        for r in ("x0", "x1", "x2", "x3", "x4", "x5"):
            regs.pop(r, None)
    print(f"{ins.address:#x}  {mn:<6} {op:<34} {note}")
print("\nfinal:", {k: v for k, v in regs.items() if k in ("x0", "x1", "x2", "w3")})
