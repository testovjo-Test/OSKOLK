@echo off
setlocal
cd /d "%~dp0"

where py >nul 2>nul
if %errorlevel%==0 (
  start "" http://127.0.0.1:3000/
  py -3 -m http.server 3000 --bind 127.0.0.1 --directory dist
  goto :eof
)

where python >nul 2>nul
if %errorlevel%==0 (
  start "" http://127.0.0.1:3000/
  python -m http.server 3000 --bind 127.0.0.1 --directory dist
  goto :eof
)

echo Python 3 is required. Download it from https://www.python.org/downloads/
echo During installation, enable "Add Python to PATH".
pause
