@echo off
rem record5_run.cmd — syslog tap + record_craft5 trigger (background-safe wrapper)
cd /d "%~dp0\..\.."
python lab\tools\syslog_capture.py --duration 420 --process mobileactivationd --trigger "python lab\tools\record_craft5.py" --trigger-delay 5 > lab\logs\record5-run.log 2>&1
