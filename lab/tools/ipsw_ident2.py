"""IPSW identification: BuildManifest role map + file magics (DMG koly / AEA TLV)."""
import plistlib, pathlib, struct

root = pathlib.Path(r'C:\3uTools\iPhone13,2,iPhone13,3_27.2.1_24B156_Restore')

# ---- BuildManifest ----
with open(root / 'BuildManifest.plist', 'rb') as f:
    bm = plistlib.load(f)

print('=== BuildManifest top keys ===')
print(list(bm.keys()))
print(f"ProductVersion={bm.get('ProductVersion')} BuildVersion={bm.get('BuildVersion')} ProductBuildVersion={bm.get('ProductBuildVersion')}")

# firmware files referenced anywhere
fw_refs = {}
for ident in bm.get('BuildIdentities', []):
    dev = ident.get('Info', {}).get('DeviceClass', '?')
    manifest = ident.get('Manifest', {})
    for name, entry in manifest.items():
        info = entry.get('Info', {})
        path = info.get('Path')
        if path:
            fw_refs.setdefault(path, set()).add((dev, name, tuple(info.get('Role', []) or entry.get('FirmwarePath', '') and () or ())))

print('\n=== firmware paths (path -> roles/devices) ===')
for path in sorted(fw_refs):
    devs = sorted({d for d, n, r in fw_refs[path]})
    names = sorted({n for d, n, r in fw_refs[path]})
    roles = sorted({r for d, n, r in fw_refs[path] if r})
    print(f'  {path}')
    print(f'    devices={devs} entries={names} roles={roles}')

# ---- file magics ----
print('\n=== extracted file magics ===')
for p in sorted(root.iterdir()):
    if not p.is_file():
        continue
    with open(p, 'rb') as f:
        head = f.read(16)
        if p.stat().st_size >= 512:
            f.seek(-512, 2)
            tail = f.read()
        else:
            tail = b''
    kind = 'unknown'
    if head[:4] == b'koly' or b'UDIF' in head:
        kind = 'DMG(udif head)'
    if b'koly' in tail[-512:]:
        kind += ' +koly-trailer'
    if head[:3] == b'AEA':
        kind = f'AEA magic ver={head[3] if len(head) > 3 else None}'
    if head[:4] == b'\x7fELF':
        kind = 'ELF'
    if head[:2] == b'PK':
        kind = 'ZIP'
    if head[:4] == b'bf03' or head[:4] == b'\x67\x73\x74\x00':
        kind = 'ramdisk-ish'
    print(f'  {p.name}: size={p.stat().st_size} head={head.hex()} -> {kind}')

# dmg sizes vs head: check first dmg bytes more (16MB one likely device-tree/logo)
for name in ('141-08824-252.dmg', '141-09491-250.dmg', '141-10399-248.dmg'):
    p = root / name
    if p.exists():
        with open(p, 'rb') as f:
            h = f.read(64)
        print(f'  {name} first64={h.hex()}')

# AEA files: dump first 64 bytes (TLV header?)
for name in ('141-08646-234.dmg.aea', '141-10105-224.dmg.aea'):
    p = root / name
    if p.exists():
        with open(p, 'rb') as f:
            h = f.read(96)
        print(f'  {name} first96={h.hex()}')
        # try ascii
        print(f'    ascii={h[:48]!r}')
