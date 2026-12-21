import warnings, asyncio
warnings.filterwarnings('ignore')
from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.afc import AfcService

BASES = [
    '/../../../../System/Library/PrivateFrameworks',
    '/../../../../System/Library/Frameworks',
    '/../../../../usr/lib',
]
CANDIDATES = [
    '/../../../../System/Library/PrivateFrameworks/CoreTrust.framework/CoreTrust',
    '/../../../../System/Library/PrivateFrameworks/CoreTrust.framework/coretrustd',
    '/../../../../System/Library/Frameworks/Security.framework/Security',
    '/../../../../usr/lib/libCoreTrust.dylib',
    '/../../../../usr/lib/libcoretrust.dylib',
]


async def run():
    ld = await create_using_usbmux()
    async with AfcService(ld) as afc:
        for base in BASES:
            try:
                items = await afc.listdir(base)
                hits = [x for x in items if any(k in x.lower() for k in ('trust', 'security', 'crypto'))]
                print(f'LIST {base} -> {len(items)} entries; hits={hits}')
            except Exception as e:
                print(f'LIST {base} -> ERR {type(e).__name__}: {str(e)[:140]}')
        for p in CANDIDATES:
            try:
                st = await afc.stat(p)
                print(f'STAT {p} -> {st}')
            except Exception as e:
                print(f'STAT {p} -> ERR {type(e).__name__}: {str(e)[:140]}')

asyncio.run(run())
