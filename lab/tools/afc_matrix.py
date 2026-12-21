import warnings, asyncio, traceback
warnings.filterwarnings('ignore')
from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.afc import AfcService

PATHS = [
    '/', '/..', '/../..', '/../../..', '/../../../..',
    '/../../../../usr', '/../../../../usr/libexec',
    '/../../Library', '/../../Library/mad', '/../../Library/mad/activation_records',
    '/../../Media', '/../../../../private', '/../../../../private/var',
    '/../../../../private/var/mobile', '/../../../../private/var/mobile/Library',
    '/../../../../private/var/mobile/Library/mad',
    '/../../../../private/var/mobile/Library/mad/activation_records',
    '/../../../../private/var/containers/Data/System',
    '/var', '/private', '/usr', '/usr/libexec',
]

async def run():
    ld = await create_using_usbmux()
    print('lockdown ok', ld.udid)
    async with AfcService(ld) as afc:
        for p in PATHS:
            try:
                items = await afc.listdir(p)
                print('LIST %-64s -> %4d entries %s' % (p, len(items), items[:6]))
            except Exception as e:
                print('LIST %-64s -> ERR %s: %s' % (p, type(e).__name__, str(e)[:120]))
        for p in ['/', '/../../../../usr/libexec', '/../../Library', '/../../../../private/var/mobile/Library']:
            try:
                st = await afc.stat(p)
                print('STAT %-64s -> %s' % (p, st))
            except Exception as e:
                print('STAT %-64s -> ERR %s: %s' % (p, type(e).__name__, str(e)[:120]))

asyncio.run(run())
