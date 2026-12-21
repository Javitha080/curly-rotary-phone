import asyncio, warnings
warnings.filterwarnings("ignore")
from pymobiledevice3.lockdown import create_using_tcp

KEYS = ("UniqueDeviceID","ProductType","ProductVersion","BuildVersion",
        "DeviceName","HardwareModel","SerialNumber","ActivationState","BrickState")

async def probe(host):
    print(f"-- {host} --")
    try:
        lk = await create_using_tcp(host, autopair=False)
    except Exception as e:
        print(f"    connect ERR {type(e).__name__}: {e}")
        return
    for k in KEYS:
        try:
            v = await lk.get_value(key=k)
            print(f"    {k:16s} = {v}")
        except Exception as e:
            print(f"    {k:16s} ERR {type(e).__name__}: {str(e)[:90]}")

async def main():
    for h in ("192.168.8.102", "192.168.8.113"):
        await probe(h)

asyncio.run(main())
