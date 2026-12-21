"""gate66 — find selref slot for handleSessionResponse via rebase fixups, then code refs"""
import pathlib, struct, sys
sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import fixups, capstone, macho_tool as M

L = []
TARGET = 0x1003c5c19  # 'handleSessionResponse:withError:' methname

allf = list(fixups.iter_fixups())
reb = [f for f in allf if f[1] == "rebase"]
L.append(f"[rebase] total {len(reb)}")
hits = [f for f in reb if f[2] == TARGET]
L.append(f"[rebase] -> methname {hex(TARGET)}: {[(hex(a), hex(v)) for a, _, v in hits]}")

# also try nearby string start (selector may start a few bytes earlier)
for delta in range(-8, 9):
    if delta == 0: continue
    t = TARGET + delta
    h = [f for f in reb if f[2] == t]
    if h:
        L.append(f"[rebase] delta {delta} -> {hex(t)}: {[(hex(a), hex(v)) for a, _, v in h]}")

# if none, list all rebases into methname section 0x1003c0000-0x1003d0000
meth = [f for f in reb if 0x1003c0000 <= f[2] < 0x1003d0000]
L.append(f"[rebase] into __objc_methname range: {len(meth)}")
for a, _, v in meth[:5]:
    L.append(f"    slot {hex(a)} -> {hex(v)}")

out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate66-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED")
for ln in L:
    print(ln[:400])
