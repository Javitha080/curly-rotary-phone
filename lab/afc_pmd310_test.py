import asyncio, inspect, sys
import pymobiledevice3
print("pymobiledevice3", getattr(pymobiledevice3, "__version__", "?"), "| python", sys.version.split()[0])
from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.afc import AfcService

async def maybe(x): return await x if inspect.isawaitable(x) else x

async def with_afc(fn):
    ld = await create_using_usbmux()
    afc = AfcService(ld)
    await maybe(afc.connect()) if hasattr(afc, "connect") else None
    try:
        return await fn(afc)
    finally:
        try: await maybe(afc.aclose())
        except Exception: pass
        try: await maybe(ld.close())
        except Exception: pass

async def test_write(path, data):
    try:
        async def op(afc):
            await maybe(afc.set_file_contents(path, data))
            return await maybe(afc.stat(path))
        st = await with_afc(op)
        print("OK  write", path, "size=", st.get("st_size"))
    except Exception as e:
        print("ERR write", path, type(e).__name__, e)

async def test_push(path):
    local = r"lab\onebyte.bin"
    open(local, "wb").write(b"Z")
    try:
        async def op(afc):
            await maybe(afc.push(local, path, progress_bar=False))
            return await maybe(afc.stat(path))
        st = await with_afc(op)
        print("OK  push ", path, "size=", st.get("st_size"))
    except Exception as e:
        print("ERR push ", path, type(e).__name__, e)

async def test_read(path):
    try:
        async def op(afc):
            return await maybe(afc.get_file_contents(path))
        d = await with_afc(op)
        print("OK  read ", path, "len=", len(d), d[:16].hex())
    except Exception as e:
        print("ERR read ", path, type(e).__name__, e)

async def main():
    print("AfcService has:", [m for m in ("set_file_contents","push","stat","get_file_contents","rm","rename","exists","listdir") if hasattr(AfcService, m)])
    await test_write("/Downloads/pmd310-a.bin", b"A" * 64)
    await test_push("/Downloads/pmd310-push.bin")
    await test_read("/Downloads/downloads.28.sqlitedb")
    await test_read("/Downloads/downloads.28.sqlitedb-wal")
    # list to see if new files landed and their sizes
    try:
        async def op(afc):
            return await maybe(afc.listdir("/Downloads"))
        names = await with_afc(op)
        keep = [n for n in names if "pmd310" in str(n) or "downloads.28" in str(n)]
        print("LIST match:", keep)
        for n in keep:
            try:
                async def st_op(afc):
                    return await maybe(afc.stat("/Downloads/" + str(n)))
                st = await with_afc(st_op)
                print("  ", n, st.get("st_size"))
            except Exception as e:
                print("  stat ERR", n, type(e).__name__, e)
    except Exception as e:
        print("LIST ERR", type(e).__name__, e)

asyncio.run(main())
