import lzfse, pathlib
src = pathlib.Path(r'C:\3uTools\iPhone13,2,iPhone13,3_27.2.1_24B156_Restore\kernelcache.research.iphone13')
data = src.read_bytes()
idx = data.find(b'bvx2')
print('size', len(data), 'bvx2', idx)
out = lzfse.decompress(data[idx:])
dst = pathlib.Path('lab/pulled/kernelcache.24B156.research.bin')
dst.write_bytes(out)
print('decompressed', len(out), 'header', out[:8].hex())
