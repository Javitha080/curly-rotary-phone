"""Reboot-proof boot capture: one relay task that reconnects through the reboot."""
import os

import asyncio, time, sys

sys.path.insert(0, r'C:\Users\Xe0n0\AppData\Local\Python\pythoncore-3.14-64\Lib\site-packages')

UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
OUT = r'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\boot-race4.log'
NEEDLES = ['should_hactivate', 'hactivate', 'FactoryActivated', 'DeviceType',
           'use_hactivation', 'dealwith_activation', 'BrickState', 'SetupDone',
           'Unbrick requested', 'UnbrickDevice', 'performMigration',
           'data_ark', 'ActivationState', 'Brick', 'temporalactivation']

async def get_ld():
    from pymobiledevice3.lockdown import create_using_usbmux
    return await create_using_usbmux(serial=UDID, connection_type='USB')

async def relay_forever(lines, stop_evt, start_time, label):
    """Connect, stream, on failure wait and reconnect — until stop_evt."""
    from pymobiledevice3.services.syslog import SyslogService
    attempt = 0
    while not stop_evt.is_set():
        attempt += 1
        svc = None
        try:
            ld = await get_ld()
            svc = SyslogService(service_provider=ld)
            await svc.connect()
            print(f'  [{label}] connected (attempt {attempt})')
            # Persistent generator — reusing it across iterations avoids
            # discarding lines that arrived in the same TCP chunk.
            gen = svc.watch()
            while not stop_evt.is_set():
                try:
                    line = await asyncio.wait_for(gen.__anext__(), timeout=10.0)
                except StopAsyncIteration:
                    if not stop_evt.is_set():
                        print(f'  [{label}] stream ended (attempt {attempt})')
                    break
                except asyncio.TimeoutError:
                    # No data for 10s — socket is dead (reboot) or idle; reconnect
                    if not stop_evt.is_set():
                        print(f'  [{label}] idle timeout (attempt {attempt})')
                    break
                text = str(line)
                lines.append(text)
                tl = text.lower()
                for n in NEEDLES:
                    if n.lower() in tl:
                        el = time.time() - start_time
                        print(f'  [HIT {el:.1f}s] {n}: {text[:300]}')
                        break
        except asyncio.CancelledError:
            break
        except Exception as e:
            if stop_evt.is_set():
                break
            print(f'  [{label}] error (attempt {attempt}): {type(e).__name__}: {e}')
        finally:
            if svc is not None:
                try:
                    await svc.close()
                except Exception:
                    pass
        if not stop_evt.is_set():
            await asyncio.sleep(2.0)  # wait for device to come back

async def main():
    lines = []
    start_time = time.time()

    print('[*] Starting self-reconnecting relay...')
    stop_evt = asyncio.Event()
    relay = asyncio.create_task(relay_forever(lines, stop_evt, start_time, 'relay'))
    await asyncio.sleep(3.0)  # let it connect and buffer

    print('[*] Triggering reboot...')
    try:
        ld = await get_ld()
        from pymobiledevice3.services.diagnostics import DiagnosticsService
        diag = DiagnosticsService(lockdown=ld)
        await diag.restart()
        print('[+] Reboot triggered')
    except Exception as e:
        print(f'[-] restart error: {e}')

    # Let the relay run through the whole reboot cycle
    print('[*] Capturing for 90s through reboot...')
    await asyncio.sleep(90.0)
    stop_evt.set()
    try:
        await asyncio.wait_for(relay, timeout=10.0)
    except Exception:
        pass

    print(f'[*] Saving {len(lines)} lines to {OUT}')
    with open(OUT, 'w', encoding='utf-8') as f:
        for line in lines:
            f.write(line + '\n')

    print('\n=== NEEDLE SUMMARY ===')
    for n in NEEDLES:
        nl = n.lower()
        hits = [l for l in lines if nl in l.lower()]
        print(f'  {n}: {len(hits)} hits')
        for h in hits[:5]:
            print(f'    {h[:280]}')

if __name__ == '__main__':
    asyncio.run(main())
