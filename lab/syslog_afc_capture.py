import asyncio
from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.os_trace import OsTraceService
from pymobiledevice3.services.afc import AfcService

KEYS = ('afc','bookassetd','atc','downloads','sandbox','denied','mobileactivation','bluetooth','systemgroup')

async def main():
    ld = await create_using_usbmux()
    hits = []

    async def reader():
        async with OsTraceService(ld) as svc:
            async for entry in svc.syslog():
                s = str(entry)
                if any(k in s.lower() for k in KEYS):
                    hits.append(s)

    task = asyncio.create_task(reader())
    await asyncio.sleep(2)
    print("--- attempting AFC write ---")
    try:
        afc = AfcService(ld)
        await afc.connect()
        try:
            await afc.set_file_contents('/Downloads/afc-syslog-test.bin', b'X' * 32)
            print("AFC WRITE OK")
        finally:
            try: await afc.aclose()
            except Exception: pass
    except Exception as e:
        print("AFC ERR", type(e).__name__, e)
    await asyncio.sleep(10)
    task.cancel()
    try: await task
    except asyncio.CancelledError: pass
    print("--- syslog matches:", len(hits), "---")
    for h in hits[-100:]:
        print(h)
    try: await ld.close()
    except Exception: pass

asyncio.run(main())
