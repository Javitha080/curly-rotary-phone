import socket, asyncio, warnings, json
warnings.filterwarnings("ignore")

PHONE = "192.168.8.102"

def tcp(host, port, t=3.0):
    s = socket.socket(); s.settimeout(t)
    try:
        s.connect((host, port)); s.close(); return "OPEN"
    except Exception as e:
        return f"{type(e).__name__}: {e}"

for p in (62078, 49152, 57141, 22, 62079):
    print(f"  {PHONE}:{p} -> {tcp(PHONE, p)}")

async def remote():
    try:
        from pymobiledevice3.lockdown import create_using_remote
        lk = await create_using_remote(host=PHONE)
        print("  remote lockdown OK")
        for k in ("UniqueDeviceID","ProductType","ProductVersion","BuildVersion","DeviceName"):
            try: print(f"    {k} = {lk.get_value(key=k)}")
            except Exception as e: print(f"    {k} ERR {type(e).__name__}: {e}")
    except Exception as e:
        print(f"  remote lockdown ERR {type(e).__name__}: {e}")

asyncio.run(remote())
