import pathlib
a=pathlib.Path('lab/pulled/kernelcache.24B119.bin').read_bytes()
b=pathlib.Path('lab/pulled/kernelcache.24B156.bin').read_bytes()
print('0x424738 old', a[0x424720:0x424770])
print('0x424738 new', b[0x424720:0x424770])
