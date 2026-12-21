import asyncio, inspect
from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.afc import AfcService

print("AfcService methods:", [m for m in dir(AfcService) if not m.startswith('_')])
for name in ('stat','push','pull','rm','listdir','mkdir','rename'):
    fn = getattr(AfcService, name, None)
    if fn: print(name, inspect.signature(fn))

async def main():
    ld = await create_using_usbmux()
    afc = AfcService(ld)
    await afc.connect()
    paths = ['/Downloads/afc-probe.txt','/Downloads/downloads.28.sqlitedb',
             '/Downloads/downloads.28.sqlitedb-wal','/Downloads/r1p_size_1.bin',
             '/Books/afc_probe5.bin','/Downloads/probe_ios27.bin']
    for p in paths:
        try:
            r = afc.stat(p)
            if inspect.isawaitable(r): r = await r
            print(p, "->", r)
        except Exception as e:
            print(p, "ERR", type(e).__name__, e)
    await afc.aclose()
    await ld.close()

asyncio.run(main())
