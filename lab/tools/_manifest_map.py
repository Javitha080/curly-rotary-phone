import plistlib, pathlib
p = pathlib.Path(r'C:\3uTools\iPhone13,2,iPhone13,3_27.2.1_24B156_Restore\BuildManifest.plist')
d = plistlib.loads(p.read_bytes())
print('ProductVersion', d.get('ProductVersion'), 'Build', d.get('ProductBuildVersion'))
for ident in d['BuildIdentities']:
    info = ident['Info']
    print('==', info.get('DeviceClass'), info.get('ProductType'), 'board', info.get('HardwareBoardId'), 'chip', info.get('HardwareChipID'), 'restoreBehavior', info.get('RestoreBehavior'))
    for name, comp in ident['Manifest'].items():
        path = comp.get('Info', {}).get('Path', '')
        if path in ('141-09491-250.dmg','141-08824-252.dmg','141-10399-248.dmg','141-08646-234.dmg.aea','141-10105-224.dmg.aea'):
            print(f'   {name:35} {path}')
