@echo off
cd /d "C:\Users\Xe0n0\Downloads\Compressed\skip reaserch"
lab\venv-pmd3-10\Scripts\python.exe -m pymobiledevice3 remote --help
echo ================
lab\venv-pmd3-10\Scripts\python.exe -m pymobiledevice3 --help | findstr /i "remote tunnel usb"
