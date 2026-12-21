import asyncio, inspect, os
from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.afc import AfcService

async def maybe(x): return await x if inspect.isawaitable(x) else x

async def with_afc(fn):
    ld = await create_using_usbmux()
    afc = AfcService(ld); await afc.connect()
    try:
        return await fn(afc)
    finally:
        try: await afc.aclose()
        except Exception: pass
        try: await ld.close()
        except Exception: pass

async def test_write(path, data):
    try:
        async def op(afc):
            await maybe(afc.set_file_contents(path, data))
            return await maybe(afc.stat(path))
        st = await with_afc(op)
        print("OK  set_file_contents", path, "size=", st.get('st_size'))
    except Exception as e:
        print("ERR set_file_contents", path, type(e).__name__, e)

async def test_push(path):
    local = r'lab\onebyte.bin'
    open(local, 'wb').write(b'Z')
    try:
        async def op(afc):
            await maybe(afc.push(local, path, progress_bar=False))
            return await maybe(afc.stat(path))
        st = await with_afc(op)
        print("OK  push", path, "size=", st.get('st_size'))
    except Exception as e:
        print("ERR push", path, type(e).__name__, e)

async def test_rename():
    try:
        async def op(afc):
            await maybe(afc.rename('/Downloads/afc-probe.txt', '/Downloads/afc-probe-renamed.txt'))
            return await maybe(afc.exists('/Downloads/afc-probe-renamed.txt'))
        ok = await with_afc(op)
        print("OK  rename ->", ok)
    except Exception as e:
        print("ERR rename", type(e).__name__, e)

async def main():
    await test_write('/Downloads/afc-a.bin', b'A')
    await test_write('/Downloads/com.apple.UserManagedAssets/afc-b.bin', b'B')
    await test_write('/DCIM/afc-c.bin', b'C')
    await test_write('/Books/afc-d.bin', b'D')
    await test_push('/Downloads/afc-push.bin')
    await test_rename()

asyncio.run(main())
