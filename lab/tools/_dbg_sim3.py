"""Instrument simulate() internals for one pc."""
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

src = pathlib.Path("lab/tools/ld_attrcallers2.py").read_text(encoding="utf-8")
cut = src.index("rows = []")
ns: dict = {"__file__": str(pathlib.Path("lab/tools/ld_attrcallers2.py").resolve())}
exec(compile(src[:cut], "ld_attrcallers2.py", "exec"), ns)

m = ns["m"]
data = ns["data"]
md = ns["md"]
cfstr_at = ns["cfstr_at"]
dec = ns["dec"]

pc = 0x1000116DC
start = max(ns["text_va"], pc - 0x80)
off = m.vm_to_off(start)
blob = data[off:off + (pc - start) + 4]
insns = list(md.disasm(blob, start))
regs: dict = {}
for ins in insns:
    if ins.address == pc:
        break
    mn, op = ins.mnemonic, ins.op_str
    if mn == "adrp":
        rd = op.split(",")[0].strip()
        tgt = int(op.split(", ")[1].lstrip("#"), 16)
        regs[rd] = tgt
        print(f"{ins.address:#x} adrp {rd}={tgt:#x}")
    elif mn == "add":
        parts = [p.strip() for p in op.split(",")]
        if len(parts) == 3:
            rd, rn, imm = parts
            base = regs.get(rn)
            if isinstance(base, int) and imm.startswith("#"):
                v = int(imm[1:], 16) if "0x" in imm else int(imm)
                sh = ", lsl #12" in op
                regs[rd] = base + (v << 12 if sh else v)
                print(f"{ins.address:#x} add {rd}={regs[rd]:#x}")
            else:
                regs.pop(rd, None)
                print(f"{ins.address:#x} add FAIL {rn}={base!r} {imm}")
        else:
            regs.pop(parts[0], None)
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
        print(f"{ins.address:#x} ldr {rd}=[{b}={base!r},{imm_s}]")
        if isinstance(base, int):
            imm = int(imm_s[1:], 16) if "0x" in imm_s else (int(imm_s[1:]) if imm_s.startswith("#") else 0)
            addr = base + imm
            try:
                o = m.vm_to_off(addr)
                import struct as _s
                v = _s.unpack_from("<Q", data, o)[0]
                d = dec(v)
                s = cfstr_at(d)
                regs[rd] = f'"{s}"' if s else d
                print(f"    -> {regs[rd]!r}")
            except Exception as e:
                print(f"    FAIL {e}")
                regs[rd] = f"[{addr:#x}]"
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
            elif val in ("x0", "x1", "x2", "x3", "x19", "x20", "x21", "x22", "x23", "x24", "x25"):
                regs[rd] = regs.get(val)
            else:
                regs.pop(rd, None)
    elif mn == "bl":
        for r in ("x0", "x1", "x2", "x3", "x4", "x5"):
            regs.pop(r, None)
        print(f"{ins.address:#x} bl clobber x0-x5")
print("final x2:", regs.get("x2"), " x1:", regs.get("x1"), " w3:", regs.get("w3"))
