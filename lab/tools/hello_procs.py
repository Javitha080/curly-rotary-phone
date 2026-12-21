import re, collections, sys, pathlib

# A: enumerate processes seen in fresh-boot syslog captures (what runs at Hello)
files = [
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\boot-race4.log",
    r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch\lab\logs\mad-spawn-syslog.txt",
]
proc = collections.Counter()
pat = re.compile(rb'(?:^|[\s\]])([A-Za-z0-9_\-\.]+)\[(\d{1,6})\]')
pat2 = re.compile(rb'process\x20([A-Za-z0-9_\-\.]+)')  # launchd lines
for f in files:
    p = pathlib.Path(f)
    if not p.exists():
        print("missing", f); continue
    data = p.read_bytes()
    for m in pat.finditer(data):
        name = m.group(1).decode(errors="replace")
        if name.isdigit() or len(name) < 3:
            continue
        proc[name] += 1
    print(f"-- {p.name}: {len(data)} bytes")

apps = [n for n, c in proc.most_common()
        if re.search(r'Setup|Spring|buddy|Buddy|Preferences|Shortcuts|siri|Siri|Media|MobileMail|mobilemail|Store|Photos|Safari|AppStore|searchparty|akd|identityservices|mediaanalysisd|photoanalysis|cloudd|bird|Health|Tips|Widget|PosterBoard|Nano|Music|Podcasts|Books|FaceTime|MobilePhone|mobilephone|Video|Nano|knowledge|suggestd|locationd|privacy|useractivity|inotify|wifid|sharingd|airdrop|nearby|Wireless', n, re.I)]
print("\n== app/UI-like processes at Hello ==")
for n in apps[:80]:
    print(f"  {n:45s} {proc[n]}")
print("\n== top 60 any ==")
for n, c in proc.most_common(60):
    print(f"  {n:45s} {c}")
