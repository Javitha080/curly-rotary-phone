"""Resolve auth_stub / objc_stub import names for the gate functions."""
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M  # noqa: E402

BIN = pathlib.Path(
    r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2"
    r"\usr\libexec\lockdownd"
)
m = M.MachO(str(BIN))

addrs = [
    0x100094648, 0x1000965A0, 0x1000953A8,
    0x1000941A8, 0x100094118, 0x100094D18,
    0x100094E98, 0x100094AF8, 0x100094B58,
    0x100094188, 0x100094168, 0x100094128,
    0x100094228, 0x100093F38, 0x100093F58, 0x100093EF8, 0x100093F78,
    0x1000946B8, 0x100094278, 0x1000957D8, 0x1000958C8,
    0x1000965A0, 0x1000953A8, 0x100094B78,
]
for a in addrs:
    name = None
    try:
        name = m.stub_name(a)
    except Exception as e:
        name = f"<err {e}>"
    if name is None:
        try:
            s = m.sym_by_addr(a)
            name = str(s)
        except Exception as e:
            name = f"<sym_by_addr err {e}>"
    print(f"  {a:#x}: {name}")

# also: dump all imports to find candidates
print("\nimports sample (grep-able):")
try:
    imps = m.imports
    print(type(imps), len(imps) if hasattr(imps, "__len__") else "")
    for it in list(imps)[:20]:
        print("   ", it)
except Exception as e:
    print("imports err", e)
