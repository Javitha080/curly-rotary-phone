import lief, struct
p='lab/pulled/ramdisk/usr/local/bin/restored_external'
b=lief.parse(p)
secs=list(b.sections)
# map VA -> bytes
ranges=[]
for s in secs:
    if s.size and s.offset and s.type.name != 'ZEROFILL':
        ranges.append((s.virtual_address, s.virtual_address+s.size, s.offset, s.name))
def read_va(va, n):
    for a,z,off,name in ranges:
        if a <= va < z:
            with open(p,'rb') as f:
                f.seek(off + (va-a)); return f.read(n)
    return b''
def dec(raw):
    if len(raw)<8: return 0
    v=struct.unpack('<Q', raw)[0]
    low=v & 0xffffffff
    if low==0: return 0
    return 0x100000000 + low
def cstr(va, maxn=200):
    out=b''
    for i in range(maxn):
        c=read_va(va+i,1)
        if not c or c==b'\0': break
        out+=c
    return out.decode('utf-8','replace')
cl_va = [s for s in secs if s.name=='__objc_classlist'][0].virtual_address
n = [s for s in secs if s.name=='__objc_classlist'][0].size // 8
print('classes', n)
for i in range(n):
    cls = dec(read_va(cl_va+i*8,8))
    if not cls: continue
    raw = read_va(cls, 0x28)
    if len(raw)<0x28: continue
    data = dec(raw[0x20:0x28])
    if not data:
        # try data at 0x18?
        data = dec(raw[0x18:0x20])
    if not data: continue
    ro = read_va(data, 0x50)
    if len(ro)<0x50: continue
    namep = dec(ro[0x18:0x20])
    name = cstr(namep) if namep else '?'
    props = dec(ro[0x40:0x48])
    print(f'{i:2} cls={cls:#x} data={data:#x} name={name} props={props:#x}')
