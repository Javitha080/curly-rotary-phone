"""Live probe: read current ApNonce + ActivationState from lockdown (USB, pinned serial).
Handles async pymobiledevice3 API."""
import os

import asyncio


async def maybe(x):
    return await x if asyncio.iscoroutine(x) else x


async def main():
    try:
        from pymobiledevice3.lockdown import create_using_usbmux
    except ImportError:
        from pymobiledevice3.lockdown import create_using_usb as create_using_usbmux

    SERIAL = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
    try:
        ld = await maybe(create_using_usbmux(serial=SERIAL))
    except TypeError:
        ld = await maybe(create_using_usbmux())

    av = getattr(ld, 'all_values', {})
    av = await maybe(av)
    if callable(av):
        av = await maybe(av())
    if isinstance(av, dict):
        print(f"connected: {av.get('ProductType')} {av.get('ProductVersion')} {av.get('BuildVersion')}")

    for key in ('ApNonce', 'Nonce', 'ActivationState', 'UnlockTimeout', 'PasswordProtected',
                'firmware-version', 'baseband-version', 'SerialNumber', 'UniqueDeviceID'):
        try:
            v = await maybe(ld.get_value(key=key))
            if isinstance(v, (bytes, bytearray)):
                print(f'  {key}: {v.hex()}')
            else:
                print(f'  {key}: {v!r}')
        except Exception as e:
            print(f'  {key}: ERR {type(e).__name__}: {str(e)[:160]}')

    if isinstance(av, dict):
        for k in sorted(av):
            if any(s in k.lower() for s in ('nonce', 'activ', 'brick', 'factory', 'setup', 'ticket')):
                v = av[k]
                if isinstance(v, (bytes, bytearray)):
                    print(f'  [all] {k}: {v.hex()}')
                else:
                    print(f'  [all] {k}: {v!r}'[:200])


asyncio.run(main())
