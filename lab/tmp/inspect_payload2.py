import sqlite3, zipfile, plistlib, pathlib, json

base = pathlib.Path("lab/payloads/r1nderpest-26.1")

print("=== fixedfile ZIP ===")
with zipfile.ZipFile(base / "fixedfile") as z:
    for i in z.infolist():
        print(f"  {i.filename!r}  {i.file_size} B")
    pl = plistlib.loads(z.read("Caches/com.apple.MobileGestalt.plist"))
    print(f"  CacheVersion={pl.get('CacheVersion')} CacheUUID={pl.get('CacheUUID')}")
    extra = pl.get("CacheExtra", {})
    print(f"  CacheExtra keys: {len(extra)}")
    for k in sorted(extra)[:60]:
        v = extra[k]
        s = repr(v)
        print(f"    {k} = {s[:100]}")
    print(f"  CacheData: {len(pl.get('CacheData',b''))} B")

for dbname in ("belliloveu.png", "apllefuckedhhh.png"):
    p = base / dbname
    print(f"\n=== {dbname} {p.stat().st_size} B ===")
    con = sqlite3.connect(f"file:{p.as_posix()}?mode=ro", uri=True)
    tabs = [r[0] for r in con.execute("SELECT name FROM sqlite_master WHERE type='table' ORDER BY name")]
    print("  tables:", tabs)
    for t in tabs:
        n = con.execute(f"SELECT COUNT(*) FROM {t}").fetchone()[0]
        cols = [r[1] for r in con.execute(f"PRAGMA table_info({t})")]
        print(f"  [{t}] rows={n} cols={len(cols)}")
        if n and t.startswith("Z"):
            for row in con.execute(f"SELECT * FROM {t} LIMIT 2"):
                pairs = []
                for c, v in zip(cols, row):
                    if v is None: continue
                    s = repr(v)
                    if len(s) > 70: s = s[:70] + "..."
                    pairs.append(f"{c}={s}")
                print("     " + " ".join(pairs[:14]))
    con.close()
