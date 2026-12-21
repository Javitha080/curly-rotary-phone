@echo off
rem record4_run.cmd — syslog tap + record_craft4 trigger (background-safe wrapper)
cd /d "%~dp0\..\.."
python lab\tools\syslog_capture.py --duration 420 --process mobileactivationd --trigger "python lab\tools\record_craft4.py" --trigger-delay 5 > lab\logs\record4-run.log 2>&1
