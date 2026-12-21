"""Trace main simulate() step by step for pc=0x1000116dc."""
import pathlib
import struct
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
print(f"start={start:#x} nins={len(insns)} first={insns[0].address:#x} last={insns[-1].address:#x}")
for ins in insns:
    if ins.address in (0x1000116C4, 0x1000116C8, 0x1000116CC):
        print(f"MATCH {ins.address:#x} {ins.mnemonic} {ins.op_str!r}")
        parts = [p.strip() for p in ins.op_str.split(",")]
        print("  parts:", parts)
