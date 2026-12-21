@echo off
echo === usb ===
python lab\tools\_usbcheck.py
echo === ping ===
ping -n 1 -w 1000 192.168.8.102
echo === albert ===
if exist lab\logs\albert-ready.flag (echo ALBERT_READY) else (echo albert-not-ready)
powershell -NoProfile -Command "Get-Content lab\logs\albert-retry.log -Tail 3 -ErrorAction SilentlyContinue"
