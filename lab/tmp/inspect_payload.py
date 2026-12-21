import sqlite3, zipfile, json, pathlib

base = pathlib.Path("lab/payloads/r1nderpest-26.1")
print("=== fixedfile (ZIP) contents ===")
with zipfile.ZipFile(base / "fixedfile") as z:
    for info in z.infolist():
        print(f"  {info.filename!r} {info.file_size} bytes compress={info.compress_type}")
    for name in z.namelist():
        if name.endswith(".plist"):
            data = z.read(name)
            print(f"  --- {name}: {len(data)} bytes, head={data[:8]!r}")
            try:
                import plistlib
                pl = plistlib.loads(data)
                print("      top-level keys:", sorted(pl) if isinstance(pl, dict) else type(pl).__name__)
                if isinstance(pl, dict):
                    for k in sorted(pl)[:12]:
                        v = pl[k]
                        s = repr(v)
                        print(f"      {k}: {s[:120]}")
            except Exception as e:
                print("      plist parse:", type(e).__name__, e)

for dbname in ("belliloveu.png", "apllefuckedhhh.png"):
    path = base / dbname
    print(f"\n=== {dbname} ({path.stat().st_size} bytes) ===")
    con = sqlite3.connect(f"file:{path.as_posix()}?mode=ro", uri=True)
    tabs = [r[0] for r in con.execute("SELECT name FROM sqlite_master WHERE type='table' ORDER BY name")]
    print("  tables:", tabs)
    for t in tabs:
        try:
            cols = [r[1] for r in con.execute(f"PRAGMA table_info({t})")]
            n = con.execute(f"SELECT COUNT(*) FROM {t}").fetchone()[0]
            print(f"  [{t}] rows={n} cols={cols}")
            if n:
                for row in con.execute(f"SELECT * FROM {t} LIMIT 3"):
                    vals = []
                    for v in row:
                        s = repr(v)
                        vals.append(s[:160] + ("..." if len(s) > 160 else ""))
                    print("     ", " | ".join(vals))
        except Exception as e:
            print(f"  [{t}] ERR {type(e).__name__}: {e}")
    con.close()
