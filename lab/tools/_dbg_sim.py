"""Run ld_attrcallers2's simulate() on one pc with tracing."""
import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

# import simulate by exec'ing the module but stopping before the caller loop
src = pathlib.Path("lab/tools/ld_attrcallers2.py").read_text(encoding="utf-8")
cut = src.index("rows = []")
ns: dict = {"__file__": str(pathlib.Path("lab/tools/ld_attrcallers2.py").resolve())}
exec(compile(src[:cut], "ld_attrcallers2.py", "exec"), ns)

simulate = ns["simulate"]
pc = 0x1000116DC
x0, x1, x2, w3, insns = simulate(pc)
print(f"x0={x0} x1={x1} x2={x2} w3={w3}")
print("window:")
for ins in insns:
    mark = "  <<<" if ins.address == pc else ""
    print(f"  {ins.address:#x}  {ins.mnemonic:<8} {ins.op_str}{mark}")
