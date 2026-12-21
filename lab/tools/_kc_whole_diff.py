import hashlib, pathlib
a = pathlib.Path('lab/pulled/kernelcache.24B119.bin').read_bytes()
b = pathlib.Path('lab/pulled/kernelcache.24B156.bin').read_bytes()
print('sizes', len(a), len(b))
print('sha256 24B119', hashlib.sha256(a).hexdigest())
print('sha256 24B156', hashlib.sha256(b).hexdigest())
print('identical', a == b)
if len(a)==len(b):
    runs=[]; start=None
    for i,(x,y) in enumerate(zip(a,b)):
        if x!=y:
            if start is None: start=i
        else:
            if start is not None:
                runs.append((start,i)); start=None
    if start is not None: runs.append((start,len(a)))
    total=sum(e-s for s,e in runs)
    print('diff bytes', total, 'runs', len(runs))
    for s,e in runs[:40]:
        print(f'  {s:#x}-{e:#x} ({e-s} bytes)')
