"""Extract ApNonce from the .shsh2 ApImg4Ticket (IMG4/IM4M ASN.1 walk) and
compare with live ApNonce c4d72167..."""
import plistlib, pathlib, hashlib

P = pathlib.Path(r'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\<ECID>_iPhone13,2_d53gap_27.2.1-24B156_a24f227b7f81fe17290130f86667ef2bd90ef5a10a5181b65ae57dff146c9084.shsh2')
LIVE = bytes.fromhex('c4d72167e96effe350eec9f64805d72a61711d76d5a4b0cd1d1a59331d114e1e')

with open(P, 'rb') as f:
    pl = plistlib.load(f)

def parse_der(buf, off=0, end=None, depth=0, path=''):
    if end is None:
        end = len(buf)
    results = []
    while off < end:
        start = off
        tag = buf[off]; off += 1
        if off >= end:
            break
        l = buf[off]; off += 1
        if l & 0x80:
            n = l & 0x7F
            if n == 0 or off + n > end:
                break
            l = int.from_bytes(buf[off:off+n], 'big'); off += n
        if off + l > end:
            break
        body_s, body_e = off, off + l
        constructed = bool(tag & 0x20)
        tagname = {0x30: 'SEQ', 0x31: 'SET', 0x06: 'OID', 0x04: 'OCTET', 0x02: 'INT', 0x13: 'IA5', 0x16: 'UTF8', 0x12: 'NUM'}.get(tag & 0x1F, f'tag{tag & 0x1F:x}')
        cls = ['UNI', 'APP', 'CTX', 'PRI'][(tag >> 6) & 3]
        full = f'{cls}.{tagname}'
        if constructed:
            sub = parse_der(buf, body_s, body_e, depth + 1, path + '/' + full)
            results.extend(sub)
        else:
            body = buf[body_s:body_e]
            if tag & 0x1F == 0x06:
                oid = '.'.join(str(b) for b in body)
                results.append((path + '/' + full, oid, body_s))
            else:
                results.append((path + '/' + full, body, body_s))
        off = body_e
    return results

for name in ('ApImg4Ticket',):
    ticket = pl[name]
    print(f'{name}: {len(ticket)} bytes, head={ticket[:8].hex()}')
    items = parse_der(ticket)
    # print structure summary + interesting leaves
    nonces = []
    for path, val, off in items:
        if isinstance(val, bytes) and len(val) == 32:
            nonces.append((path, val, off))
        if isinstance(val, str) and val.startswith('1.2.840.113635'):
            pass  # apple OIDs common
    print(f'\n32-byte octet strings found: {len(nonces)}')
    for path, val, off in nonces:
        match = ' <<< LIVE MATCH' if val == LIVE else ''
        print(f'  off={off} {val.hex()}{match}')
        print(f'    path={path}')

    # also print all leaves with sizes <= 64 for structure context
    print('\nsmall leaves:')
    for path, val, off in items:
        if isinstance(val, bytes) and 0 < len(val) <= 48:
            print(f'  off={off} {path}: {val.hex()}')
