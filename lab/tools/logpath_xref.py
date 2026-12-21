"""Device state probe: uptime, pids (mad/lockdownd/SpringBoard/Setup), and
xrefs in mad to the mobileactivationd.log path cstring."""
import struct, asyncio, sys, time
sys.path.insert(0, r'C:\Users\Xe0n0\AppData\Local\Python\pythoncore-3.14-64\Lib\site-packages')
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

MAD = r'D:\Pentesting\rea\tmp\opencode\pulled-24B156\24B156__iPhone13,2\usr\libexec\mobileactivationd'
LOGPATH = b'/private/var/mobile/Library/Logs/mobileactivationd/mobileactivationd.log'

async def probe():
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.os_trace import OsTraceService
    try:
        ld = await create_using_usbmux(serial='<DEVICE_UDID>', connection_type='USB')
        os_trace = OsTraceService(lockdown=ld)
        plist = await os_trace.get_pid_list()
        payload = plist.get('Payload', plist)
        want = ('mobileactivationd', 'lockdownd', 'SpringBoard', 'Setup', 'backboardd', 'budd', 'afcd')
        print('--- key pids ---')
        for pid, info in sorted(payload.items(), key=lambda kv: int(kv[0])):
            name = info.get('ProcessName', '') if isinstance(info, dict) else str(info)
            if any(w.lower() in name.lower() for w in want):
                print(f'  pid {pid}: {name}')
        print(f'total procs: {len(payload)}')
    except Exception as e:
        print(f'probe error: {e}')

def xref_logpath():
    print('\n=== xrefs to mobileactivationd.log path in mad ===')
    with open(MAD, 'rb') as f:
        data = f.read()
    # find cstring file offset
    fo = data.find(LOGPATH)
    if fo < 0:
        print('  cstring not found')
        return
    va = 0x100000000 + fo
    print(f'  cstring at {hex(va)} (fileoff {hex(fo)})')
    # scan __text adrp+add
    tva, tsz, tfo = 0x100001780, 0x34ca7c, 0x1780
    blob = data[tfo:tfo+tsz]
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    hits = []
    for i in range(0, len(blob)-3, 4):
        w = struct.unpack_from('<I', blob, i)[0]
        if (w >> 24) & 0x1F != 0x10 or (w & 0x80000000) == 0:
            continue
        immlo = (w >> 29) & 3
        immhi = (w >> 5) & 0x7FFFF
        imm = (immhi << 2) | immlo
        if imm & (1 << 20):
            imm -= (1 << 21)
        pc = tva + i
        page = (pc & ~0xFFF) + (imm << 12)
        rd = w & 0x1F
        for k in range(1, 6):
            if i + 4*k + 4 > len(blob):
                break
            w2 = struct.unpack_from('<I', blob, i + 4*k)[0]
            if (w2 & 0xFFC00000) == 0x91000000 and ((w2 >> 5) & 0x1F) == rd:
                imm12 = (w2 >> 10) & 0xFFF
                if (w2 >> 22) & 1:
                    imm12 <<= 12
                val = page + imm12
                if val == va:
                    hits.append(pc)
                break
    # resolve symbols
    ncmds = struct.unpack_from('<I', data, 16)[0]
    off = 32
    symoff = stroff = None; nsyms = 0
    for _ in range(ncmds):
        cmd, cmdsz = struct.unpack_from('<II', data, off)
        if cmd == 0x2:
            symoff, nsyms, stroff, strsize = struct.unpack_from('<IIII', data, off+8)
        off += cmdsz
    syms = []
    for i in range(nsyms):
        so = symoff + i * 16
        n_strx, n_type, n_sect, n_desc, n_value = struct.unpack_from('<IBBhQ', data, so)
        if n_value:
            end = data.find(b'\x00', stroff + n_strx)
            syms.append((n_value, data[stroff+n_strx:end].decode('utf-8', 'replace')))
    syms.sort()
    def sym_le(v):
        best = None
        for sv, sn in syms:
            if sv == v: return sn
            if sv < v: best = (sv, sn)
            else: break
        return f'{best[1]}+{v-best[0]:#x}' if best else '?'
    print(f'  {len(hits)} refs:')
    for pc in hits:
        print(f'    {hex(pc)} in {sym_le(pc)}')

if __name__ == '__main__':
    xref_logpath()
    asyncio.run(probe())
