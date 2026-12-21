import asyncio, inspect
from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.afc import AfcService

async def maybe(x): return await x if inspect.isawaitable(x) else x

async def main():
    ld = await create_using_usbmux()
    afc = AfcService(ld); await afc.connect()
    tests = [
        ('/Downloads/afc-1byte.bin', b'A'),
        ('/Downloads/com.apple.UserManagedAssets/afc-1byte.bin', b'A'),
        ('/DCIM/afc-1byte.bin', b'A'),
        ('/Books/afc-1byte.bin', b'A'),
    ]
    for path, data in tests:
        try:
            await maybe(afc.set_file_contents(path, data))
            st = await maybe(afc.stat(path))
            print("OK", path, st.get('st_size'))
        except Exception as e:
            print("ERR", path, type(e).__name__, e)
    await afc.aclose(); await ld.close()

asyncio.run(main())
