"""Probe lockdown domains for boot-nonce / generator readability."""
import os

import asyncio


async def maybe(x):
    return await x if asyncio.iscoroutine(x) else x


async def main():
    from pymobiledevice3.lockdown import create_using_usbmux
    SERIAL = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
    try:
        ld = await maybe(create_using_usbmux(serial=SERIAL))
    except TypeError:
        ld = await maybe(create_using_usbmux())

    probes = [
        (None, 'boot-nonce'),
        (None, 'ApNonce'),
        ('com.apple.mobile.iTunes', 'boot-nonce'),
        ('com.apple.mobile.iTunes', 'ApNonce'),
        ('com.apple.mobile.iTunes', 'SerialNumber'),
        ('com.apple.mobile.backup', 'boot-nonce'),
        ('com.apple.disk_usage', 'boot-nonce'),
        (None, 'EffectiveActivationState'),
        (None, 'IsUnactivated'),
        (None, 'ActivationRecords'),
        (None, 'MobileGestalt'),
    ]
    for domain, key in probes:
        try:
            if domain:
                v = await maybe(ld.get_value(key=key, domain=domain))
            else:
                v = await maybe(ld.get_value(key=key))
            if isinstance(v, (bytes, bytearray)):
                print(f'  [{domain}] {key}: {v.hex()}')
            else:
                print(f'  [{domain}] {key}: {v!r}'[:300])
        except Exception as e:
            print(f'  [{domain}] {key}: ERR {type(e).__name__}: {str(e)[:100]}')

    # whole iTunes domain dump
    try:
        d = await maybe(ld.get_value(domain='com.apple.mobile.iTunes'))
        if isinstance(d, dict):
            for k, v in sorted(d.items()):
                if isinstance(v, (bytes, bytearray)):
                    print(f'  [iTunes] {k}: {v.hex()}')
                else:
                    print(f'  [iTunes] {k}: {v!r}'[:200])
    except Exception as e:
        print(f'  [iTunes] dump: ERR {type(e).__name__}: {str(e)[:120]}')


asyncio.run(main())
