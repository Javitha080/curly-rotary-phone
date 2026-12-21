import warnings, asyncio
warnings.filterwarnings('ignore')
from pymobiledevice3.lockdown import create_using_usbmux
from pymobiledevice3.services.afc import AfcService

PATHS = [
    '/../Library', '/../Library/mad', '/../Library/mad/activation_records',
    '/../Library/Logs', '/../Library/Preferences',
    '/../../../var/containers/Data/System',
    '/../../../var/containers/Data/Application',
    '/../../../var/containers/Bundle/Application',
    '/../../../var/mobile/Library/mad',
    '/../../../../private/etc', '/../../../../private/etc/passwd',
    '/../../../../usr/libexec/mobileactivationd',
    '/../../../../usr/libexec/afcd',
    '/../../../../System', '/../../../../System/Library',
    '/../../../../Library', '/../../../../bin', '/../../../../sbin',
    '/../../../../tmp', '/../../../../dev',
    '/../../../db', '/../../../preboot', '/../../../xarts', '/../../../system_data',
    '/../../../../usr/share', '/../../../../usr/lib',
]

async def run():
    ld = await create_using_usbmux()
    async with AfcService(ld) as afc:
        for p in PATHS:
            try:
                items = await afc.listdir(p)
                print('LIST %-58s -> %4d %s' % (p, len(items), items[:8]))
            except Exception as e:
                print('LIST %-58s -> ERR %s %s' % (p, type(e).__name__, str(e)[:90]))

asyncio.run(run())
