"""gate59 — call graph: who calls the verify/import wrappers, and what does the OLLVM zone call

Wrappers:
  lockcrypto_verify        0x1002e8e7c
  hybrid verify            0x100341e34
  RSA verify               0x100342038
  ECDSA verify             0x100342314
  (ccec_import_pub_2 fn)   0x100342604
  (compressed x962 fn)     0x10034279c
  compact import fn        0x10033eee0
  alloc helper             0x100341f78

Also: every bl target in OLLVM zone 0x100340000-0x100342000 (contains _mbdz5ztWyQD
0x100340d54, fn2 0x100340ea8, handshake proc 0x1003413b8).
"""
import pathlib, struct, sys
sys.stdout.reconfigure(encoding="utf-8", errors="replace")
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import macho_tool as M, capstone, fixups

BIN = pathlib.Path(r"D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd")
m = M.MachO(str(BIN)); data = m.data
L = []

def u32(va):
    try: return struct.unpack_from("<I", data, m.vm_to_off(va))[0]
    except Exception: return 0
def qword(va):
    try: return struct.unpack_from("<Q", data, m.vm_to_off(va))[0]
    except Exception: return 0

WRAPPERS = {
    0x1002e8e7c: "lockcrypto_verify",
    0x100341e34: "hybrid_verify",
    0x100342038: "rsa_verify",
    0x100342314: "ecdsa_verify",
    0x100342604: "ccec_import2_fn",
    0x10034279c: "x962_import_fn",
    0x10033eee0: "compact_import_fn",
    0x100341f78: "alloc_helper",
    0x1003413b8: "handshake_processor",
    0x100340d54: "_mbdz5ztWyQD",
    0x100340ea8: "fn2",
}

# all bl sites -> target map
bls = []
va = 0x100000000
while va < 0x100360000:
    w = u32(va)
    if (w & 0xFC000000) == 0x94000000:
        off = (w & 0x03FFFFFF) << 2
        if off & 0x08000000: off -= 0x10000000
        bls.append((va, va + off))
    va += 4

# [1] callers of each wrapper
for t, name in WRAPPERS.items():
    callers = [c for c, x in bls if x == t]
    L.append(f"[1] {name} ({hex(t)}) <- {[hex(c) for c in callers][:25]}")

# [2] OLLVM zone outgoing calls
L.append("\n[2] OLLVM zone 0x100340000-0x100342000 outgoing bl:")
ollvm = {}
for c, t in bls:
    if 0x100340000 <= c < 0x100342000:
        ollvm.setdefault(t, []).append(c)
for t in sorted(ollvm):
    nm = WRAPPERS.get(t)
    L.append(f"    {hex(t)}{'  <== ' + nm if nm else ''}  from {[hex(c) for c in ollvm[t]][:6]}")

# [3] what does 0x100341f78 (alloc_helper) look like + callers
L.append("\n[3] alloc_helper callers: " + str([hex(c) for c, x in bls if x == 0x100341f78][:20]))

out = pathlib.Path(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\gate59-out.txt")
out.write_text("\n".join(L), encoding="utf-8", errors="replace")
print("SAVED", len(L))
for ln in L:
    print(ln[:500])
