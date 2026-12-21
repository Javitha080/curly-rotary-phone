$root = 'C:\Users\Xe0n0\Downloads\Compressed\skip reaserch'
Write-Output '== dirs matching venv =='
Get-ChildItem -LiteralPath $root -Directory | Where-Object { $_.Name -match 'venv|env' } | ForEach-Object { $_.Name }
Write-Output '== venv-pmd3-10 python version =='
& "$root\lab\venv-pmd3-10\Scripts\python.exe" -c 'import sys; print(sys.version)'
Write-Output '== venv modules =='
& "$root\lab\venv-pmd3-10\Scripts\python.exe" -c 'import importlib.util as u; print({m: bool(u.find_spec(m)) for m in ["capstone","lief","pymobiledevice3","construct"]})'
Write-Output '== system python =='
try { & python -c 'import sys; print(sys.version)' } catch { Write-Output 'no system python' }
try { & python -c 'import importlib.util as u; print({m: bool(u.find_spec(m)) for m in ["capstone","lief","pymobiledevice3","construct"]})' } catch { }
Write-Output '== other pythons =='
Get-Command python,py -ErrorAction SilentlyContinue | ForEach-Object { $_.Source }
