import sys; sys.path.insert(0,"lab/tools")
import ma_xref as X
ins=list(X.MD.disasm(X.CODE, X.TEXT_VA))
print("insns:",len(ins),"last",hex(ins[-1].address) if ins else None)
print("skipdata:", X.MD.skipdata)
def str_va(t):
    i=X.RAW.find(t.encode())
    for vm,off,sz in X.SEGS:
        if off<=i<off+sz: return vm+(i-off)
    return None
for t in ["HasBaseband","effective-production-status-ap","certificate-security-mode"]:
    va=str_va(t); print(t, hex(va) if va else None, "refs", len(X.str_refs(va)) if va else 0)
