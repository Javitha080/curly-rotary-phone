"""Tight boot capture: start syslog relay, reboot, capture should_hactivate dump."""
import os

import asyncio, time, sys, os

sys.path.insert(0, r'C:\Users\Xe0n0\AppData\Local\Python\pythoncore-3.14-64\Lib\site-packages')

async def main():
    from pymobiledevice3.lockdown import create_using_usbmux
    from pymobiledevice3.services.os_trace import OsTraceService
    
    UDID = os.environ.get("DEVICE_UDID", "<DEVICE_UDID>")
    out_path = r'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\boot-race3.log'
    
    print('[*] Connecting to device...')
    ld = await create_using_usbmux(serial=UDID, connection_type='USB')
    
    # Start syslog relay
    print('[*] Starting syslog relay...')
    os_trace = OsTraceService(lockdown=ld)
    
    lines = []
    start_time = time.time()
    
    def on_line(line):
        lines.append(line)
        text = line if isinstance(line, str) else str(line)
        # Print needle hits immediately
        for needle in ['should_hactivate', 'hactivate', 'FactoryActivated', 'BrickState', 'SetupDone', 'DeviceType', 'dev.board', 'MachineHack']:
            if needle.lower() in text.lower():
                print(f'[HIT {time.time()-start_time:.1f}s] {text[:200]}')
                break
    
    # Start relay in background using correct API
    relay_task = asyncio.create_task(_run_relay(os_trace, on_line))
    
    # Wait for relay to stabilize
    print('[*] Waiting 2s for relay...')
    await asyncio.sleep(2)
    
    # Reboot
    print('[*] Triggering reboot via DiagnosticsService...')
    try:
        from pymobiledevice3.services.diagnostics import DiagnosticsService
        diag = DiagnosticsService(lockdown=ld)
        await diag.restart()
        print('[+] Reboot triggered')
    except Exception as e:
        print(f'[-] Reboot failed: {e}')
        # Try alternative
        try:
            await ld.request('Restart', label='boot-race')
            print('[+] Reboot triggered via lockdown')
        except Exception as e2:
            print(f'[-] Lockdown restart also failed: {e2}')
    
    # Capture for 60s across reboot
    print('[*] Capturing for 60s...')
    await asyncio.sleep(60)
    
    relay_task.cancel()
    
    # Save
    with open(out_path, 'w', encoding='utf-8') as f:
        for line in lines:
            f.write(str(line) + '\n')
    
    print(f'[+] Saved {len(lines)} lines to {out_path}')
    
    # Needle scan
    hits = []
    for i, line in enumerate(lines):
        text = line if isinstance(line, str) else str(line)
        for needle in ['should_hactivate', 'hactivate', 'FactoryActivated', 'dev.board', 'MachineHack']:
            if needle.lower() in text.lower():
                hits.append((i, text))
                break
    
    print(f'[*] Needle hits: {len(hits)}')
    for i, text in hits[:30]:
        print(f'  [{i}] {text[:200]}')

async def _run_relay(os_trace, callback):
    try:
        async for entry in os_trace.syslog():
            callback(entry)
    except asyncio.CancelledError:
        pass
    except Exception as e:
        print(f'[-] Relay error: {e}')

if __name__ == '__main__':
    asyncio.run(main())
