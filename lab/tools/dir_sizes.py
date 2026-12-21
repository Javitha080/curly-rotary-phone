import subprocess, os, collections

os.chdir(r"C:\Users\Xe0n0\Downloads\Compressed\skip reaserch")
files = subprocess.run(["git", "ls-files", "-z"], capture_output=True).stdout.split(b"\0")
files = [f.decode("utf-8", "replace") for f in files if f]

sizes = collections.Counter()
for f in files:
    top = f.split("/")[0]
    try:
        sizes[top] += os.path.getsize(f)
    except OSError:
        pass

for top, sz in sizes.most_common():
    print(f"{sz/1048576:10.1f} MB  {top}")
print(f"TOTAL {sum(sizes.values())/1048576:.1f} MB, {len(files)} files")
