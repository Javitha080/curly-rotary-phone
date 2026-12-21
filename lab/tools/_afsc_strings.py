import pathlib
a=pathlib.Path('lab/pulled/kernelcache.24B119.bin').read_bytes()
b=pathlib.Path('lab/pulled/kernelcache.24B156.bin').read_bytes()
print('OLD cstring window:')
print(a[0x427a90:0x427c20].decode('latin-1'))
print('NEW cstring window:')
print(b[0x427a90:0x427c20].decode('latin-1'))
