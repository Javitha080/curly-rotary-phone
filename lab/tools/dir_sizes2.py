import subprocess, os, collections

os.chdir(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch")
files = [f.decode("utf-8", "replace") for f in
         subprocess.run(["git", "ls-files", "-z"], capture_output=True).stdout.split(b"\0") if f]

for prefix in ("lab/", "analysis/"):
    sizes = collections.Counter()
    for f in files:
        if f.startswith(prefix):
            parts = f.split("/")
            key = "/".join(parts[:3]) if len(parts) >= 3 else f
            try:
                sizes[key] += os.path.getsize(f)
            except OSError:
                pass
    print(f"== {prefix} ==")
    for key, sz in sizes.most_common(30):
        print(f"{sz/1048576:10.1f} MB  {key}")
    print()
