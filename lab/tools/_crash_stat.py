import json, pathlib
p=pathlib.Path('lab/snapshots/crash-report-20261208-003317.json')
d=json.loads(p.read_text(encoding='utf-8'))
for step in d['steps']:
    print('flush', step['flush_ack'], 'entries', step['entries_total'], 'ips', step['ips_total'])
    for row in step['ips']:
        if 'diagnostics' in row['path'].lower() or 'WebSheet' in row['path'] or 'Setup' in row['path']:
            st=row['stat']
            print(row['path'])
            print('  stat', st)
