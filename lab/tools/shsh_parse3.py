"""Parse SHSH2 plists: generator, ticket components, sizes; compare with held blobs."""
import plistlib, pathlib, hashlib

shsh_dir = pathlib.Path(r'C:\3uTools\Shsh')
for p in sorted(shsh_dir.glob('*.plist')):
    print(f'\n=== {p.name} ({p.stat().st_size} bytes) ===')
    try:
        with open(p, 'rb') as f:
            pl = plistlib.load(f)
    except Exception as e:
        print(f'  load error: {e}')
        continue
    if not isinstance(pl, dict):
        print(f'  type={type(pl)}')
        continue
    for k in sorted(pl.keys()):
        v = pl[k]
        if isinstance(v, (bytes, bytearray)):
            h = hashlib.sha256(v).hexdigest()[:16]
            print(f'  {k}: <{len(v)} bytes> sha256:{h}...')
        elif isinstance(v, dict):
            print(f'  {k}: dict keys={list(v.keys())[:8]}')
        else:
            print(f'  {k}: {v!r}'[:200])
    # dig into AP/Ticket nested
    for k in ('APTicket', 'BBTicket', 'BasebandFirmware', 'BasebandTicket', 'MESuTicket', 'PearlCertificationRootPub', 'ApImg4Ticket', 'ApTicket'):
        if k in pl and isinstance(pl[k], dict):
            for k2, v2 in pl[k].items():
                if isinstance(v2, (bytes, bytearray)):
                    print(f'    {k}.{k2}: <{len(v2)} bytes>')
                else:
                    print(f'    {k}.{k2}: {v2!r}'[:160])
    # generator often under TSSRequest -> ... -> Generator
    def walk(obj, path=''):
        if isinstance(obj, dict):
            for k, v in obj.items():
                if k in ('Generator', 'generator') or (isinstance(v, str) and v.startswith('0x') and len(v) == 18):
                    print(f'  generator@{path}/{k}: {v}')
                walk(v, path + '/' + str(k))
        elif isinstance(obj, list):
            for i, v in enumerate(obj):
                walk(v, f'{path}[{i}]')
    walk(pl)
    # full parametersLog
    plog = pl.get('parametersLog')
    if isinstance(plog, dict):
        for k, v in plog.items():
            if isinstance(v, (bytes, bytearray)):
                print(f'  parametersLog.{k}: {v.hex()}')
            else:
                print(f'  parametersLog.{k}: {v!r}')
