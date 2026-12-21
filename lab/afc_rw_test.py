import asyncio, inspect
from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.afc import AfcService

async def maybe(x):
    return await x if inspect.isawaitable(x) else x

async def main():
    ld = await create_using_usbmux()
    afc = AfcService(ld)
    await afc.connect()

    for p in ['/Downloads/downloads.28.sqlitedb-wal','/Downloads/downloads.28.sqlitedb']:
        try:
            data = await maybe(afc.get_file_contents(p))
            print("READ", p, len(data), data[:16].hex())
            open(r'lab\deployed-' + p.rsplit('/',1)[-1], 'wb').write(data)
        except Exception as e:
            print("READ ERR", p, type(e).__name__, e)

    test = b'B' * 4096
    try:
        await maybe(afc.set_file_contents('/Downloads/afc-write-test.bin', test))
        print("WRITE set_file_contents ok")
    except Exception as e:
        print("WRITE ERR", type(e).__name__, e)

    for p in ['/Downloads/afc-write-test.bin']:
        try:
            st = await maybe(afc.stat(p)); print("STAT", p, st)
            data = await maybe(afc.get_file_contents(p)); print("READBACK", len(data), data[:8])
        except Exception as e:
            print("POST ERR", p, type(e).__name__, e)

    await afc.aclose(); await ld.close()

asyncio.run(main())
