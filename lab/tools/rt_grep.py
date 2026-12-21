"""Stream-scan 69MB realtime syslog for activation needles; save hits per needle."""
import pathlib, re, collections

log = pathlib.Path(r'C:\3uTools\RealtimeLog\iPhone.log')
out_dir = pathlib.Path(r'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs')

NEEDLES = {
    'mad': re.compile(r'mobileactivationd', re.I),
    'ma_prefix': re.compile(r'\bMA:', re.I),
    'hactivate': re.compile(r'hactivate', re.I),
    'unbrick': re.compile(r'unbrick|brickstate|brick', re.I),
    'activation_state': re.compile(r'activationstate|activation_state|GetActivationState|MAE', re.I),
    'setupdone': re.compile(r'SetupDone|SetupFinished|purplebuddy|purpleshow', re.I),
    'buddy': re.compile(r'\bbuddy\b|SpringBoard.*[Ss]etup', re.I),
    'factory': re.compile(r'FactoryActivated|factory', re.I),
    'lockdown_act': re.compile(r'lockdownd.*(activ|ticket)|activ.*lockdownd', re.I),
    'reverseproxy': re.compile(r'PurpleReverseProxy|reverseproxy', re.I),
    'activationd_msg': re.compile(r'activation', re.I),
}

counts = collections.Counter()
samples = {k: [] for k in NEEDLES}
CAP = 300
first_ts = last_ts = None
mad_lines = 0

with open(log, 'r', encoding='utf-8', errors='replace') as f:
    for line in f:
        if first_ts is None:
            first_ts = line[:15]
        last_ts = line[:15]
        if 'mobileactivationd(' in line:
            mad_lines += 1
            if len(samples['mad']) < CAP:
                samples['mad'].append(line.rstrip())
        low = line.lower()
        for k, rx in NEEDLES.items():
            if k == 'mad':
                continue
            if rx.search(line):
                counts[k] += 1
                if len(samples[k]) < CAP:
                    samples[k].append(line.rstrip())

print(f'time range: {first_ts} .. {last_ts}')
print(f'mad(os_log) lines: {mad_lines}')
for k in NEEDLES:
    if k == 'mad':
        print(f'  {k}: {len(samples[k])} saved (cap {CAP})')
    else:
        print(f'  {k}: {counts[k]} hits, {len(samples[k])} saved')

for k, lines in samples.items():
    if lines:
        p = out_dir / f'rt-{k}.txt'
        p.write_text('\n'.join(lines), encoding='utf-8')
        print(f'wrote {p.name} ({len(lines)} lines)')
