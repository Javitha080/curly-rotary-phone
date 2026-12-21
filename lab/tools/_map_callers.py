import json, sys
g = json.load(open(r"lab\disasm\agent2\callgraph.json"))
syms = {int(k,16): v for k, v in g["symbols"].items()}
keys = sorted(syms)
import bisect
def enclosing(a):
    i = bisect.bisect_right(keys, a) - 1
    if i < 0: return None
    k = keys[i]
    return syms[k], a - k
def callers(t):
    out=[]
    for e in g["edges"]:
        if e[1]==t and e[2]=="call":
            out.append(e[0])
    return out
for t,label in ((0x1002ec654,"_use_hactivation"),(0x1002f401c,"_dealwith_activation"),(0x1002ec4d0,"should_hactivate")):
    print(f"== callers of {label} ({t:#x})")
    for c in callers(t):
        nm, off = enclosing(c)
        print(f"   {c:#x}  in {nm}+0x{off:x}" if nm else f"   {c:#x}  <unknown>")
