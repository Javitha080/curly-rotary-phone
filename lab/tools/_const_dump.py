import lief, struct
p='lab/pulled/ramdisk/usr/local/bin/restored_external'
b=lief.parse(p); secs={s.name:s for s in b.sections}; s=secs['__const']; d=bytes(s.content)
base=s.virtual_address
lo=0x4e00; hi=0x5200
for i in range(lo,hi,8):
    v=struct.unpack_from('<Q', d, i)[0]
    # decode low32 as VA
    va=0x100000000+(v&0xffffffff)
    ascii_=d[i:i+8]
    print(f'{i:04x} {v:016x} lowva={va:011x} bytes={ascii_.hex(" ")}  {ascii_}')
