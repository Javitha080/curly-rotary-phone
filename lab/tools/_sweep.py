import socket, concurrent.futures as cf

def probe(ip):
    out = []
    for port in (62078, 49152, 62079):
        s = socket.socket(); s.settimeout(0.35)
        try:
            s.connect((ip, port)); s.close(); out.append(port)
        except Exception:
            pass
    return (ip, out) if out else None

ips = [f"192.168.8.{i}" for i in range(1, 255)]
hits = []
with cf.ThreadPoolExecutor(max_workers=128) as ex:
    for r in ex.map(probe, ips):
        if r: hits.append(r)
print("hosts with iOS-ish ports open:")
for ip, ports in sorted(hits):
    print(f"  {ip}  ports {ports}")
if not hits:
    print("  none")
