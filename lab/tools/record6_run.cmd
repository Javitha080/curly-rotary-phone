@echo off
rem record6_run.cmd — record_craft6 latch-defeat run (direct, ~25 min, no syslog trigger)
cd /d "%~dp0\..\.."
python lab\tools\record_craft6.py > lab\logs\record6-run.log 2>&1
