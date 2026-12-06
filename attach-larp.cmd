@echo off
rem Injects gta6master into larp.exe. Start the game with larp and enter Story Mode first.
rem Injecte gta6master dans larp.exe. Lance d'abord le jeu avec larp et entre en mode histoire.
set "PID="
for /f "tokens=2 delims=," %%p in ('tasklist /fi "imagename eq larp.exe" /fo csv /nh 2^>nul ^| find /i "larp.exe"') do set "PID=%%~p"
if not defined PID (echo larp.exe is not running / larp.exe ne tourne pas. & pause & exit /b 1)
"%~dp0gta6master-cli.exe" attach %PID%
pause
