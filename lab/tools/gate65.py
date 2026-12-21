"""gate65 — find handleSessionResponse selector via fixups bind names + selref scan"""
import pathlib, struct, sys
sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import fixups

L = []
imps = fixups.imports()
hits = {va: n for va, n in imps.items() if "handleSession" in n or "SessionResponse" in n}
L.append(f"[imports] handleSession* : {[(hex(v), n) for v, n in hits.items()]}")

# all imports containing 'ession'
sess = {va: n for va, n in imps.items() if "ession" in n}
L.append(f"[imports] *ession* ({len(sess)}):")
for v, n in sorted(sess.items()):
    L.append(f"    {hex(v)} {n}")

# iter_fixups over selrefs section
allf = list(fixups.iter_fixups())
L.append(f"[fixups] total {len(allf)}")
selhits = []
for item in allf:
    # item shape unknown; inspect
    if len(selhits) == 0 and allf.index(item) < 3:
        L.append(f"[fixups] sample: {item!r}")
    s = repr(item)
    if "handleSession" in s:
        selhits.append(item)
L.append(f"[fixups] handleSession hits ({len(selhits)}):")
for h in selhits[:20]:
    L.append(f"    {h!r}")

out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate65-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L[:40]:
    print(ln[:400])
