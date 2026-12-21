import pathlib, re

path = 'lab/disasm/verify_activation_record_certificates.asm'
lines = pathlib.Path(path).read_text(encoding='utf-8').splitlines()
addrs = []
for i, ln in enumerate(lines):
    mm = re.match(r'^(0x[0-9a-f]+):', ln)
    if mm:
        addrs.append((i, int(mm.group(1), 16)))

# find calls to _lockcrypto_verify_device_cert, _copyRootCertificate, _lockcrypto_verify
targets = {
    'device_cert': 0x1002e9d28,
    'copyroot': None,  # resolved by name
}
for i, a in addrs:
    ln = lines[i]
    if 'bl       #0x1002e9d28' in ln:
        lo = max(0, i - 55)
        print(f'==== call at {ln.split(":")[0]} (context) ====')
        for j in range(lo, min(len(lines), i + 8)):
            print(lines[j])
        print()
