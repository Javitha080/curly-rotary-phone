import sys, struct, json
sys.path.insert(0,'lab/tools')
import macho_tool as M
m = M.MachO(r'lab\pulled\ipsw-24B156\mobileactivationd')
base = 0x100000000
sr = json.load(open(r'lab\disasm\agent2\strxref.json'))
refs = {int(k,16): v for k, v in sr['refs'].items()}
targets = {0x1003f5808:'serverKP',0x1003f5868:'HandshakeResponseMessage',0x1003f5888:'SUInfo',0x1003f58a8:'FDRBlob',0x1003f58c8:'CollectionBlob'}
hits=0
for sec in m.sections:
    if sec['name'] not in ('__const','__data','__objc_const','__cfstring','__objc_classlist','__objc_protolist','__objc_ivar'):
        continue
    for rel in range(0, max(0,sec['size']-7), 8):
        a = sec['addr'] + rel
        b = m.read(a, 8)
        if not b or len(b) < 8: continue
        raw = struct.unpack('<Q', b)[0]
        if (raw>>62)&1: continue
        t = raw & 0x7FFFFFFFFFF
        if base + t in targets:
            hits+=1
            print(f"slot {a:#x} in {sec['seg']},{sec['name']} -> {targets[base+t]}")
            for ca, kind in refs.get(a, []):
                print(f"    code ref {ca:#x} ({kind})")
print("hits", hits)
