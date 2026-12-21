import json, pathlib
d = json.loads(pathlib.Path('lab/pulled/kc-24B156.kexts.json').read_text())
names = sorted(k['name'] for k in d['kexts'])
for pat in ('image4','amfi','sep','usb','baseband','mobileactivation','lockdown','crypto','aks','sandbox','apfs','nvme','sdio','pci'):
    print('==', pat)
    for n in names:
        if pat in n.lower():
            print('  ', n)
print('total', len(names))
