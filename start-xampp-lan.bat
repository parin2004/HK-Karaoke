@echo off
setlocal
cd /d "%~dp0"

echo ==========================================
echo Hankha Hospital New Year Karaoke 2027
echo Dedicated Intranet / LAN mode
echo ==========================================
echo.
set /p SERVER_IP=Enter this server's fixed LAN IPv4 address (example 192.168.50.10): 
if "%SERVER_IP%"=="" (
  echo Server IP is required.
  pause
  exit /b 1
)

where py >nul 2>nul
if errorlevel 1 (
  echo Python Launcher not found. Install Python 3.10+ from https://www.python.org/downloads/windows/
  echo During setup, enable "Add Python to PATH".
  pause
  exit /b 1
)

if not exist "%LOCALAPPDATA%\HankhaKaraoke" mkdir "%LOCALAPPDATA%\HankhaKaraoke"
if not exist "%LOCALAPPDATA%\HankhaKaraoke\state" mkdir "%LOCALAPPDATA%\HankhaKaraoke\state"

set WATERMUSIC_HOST=0.0.0.0
set WATERMUSIC_PORT=8080
set WATERMUSIC_PUBLIC_URL=http://%SERVER_IP%:8080
set WATERMUSIC_ROOMS_FILE=%LOCALAPPDATA%\HankhaKaraoke\rooms.json
set XDG_STATE_HOME=%LOCALAPPDATA%\HankhaKaraoke\state

if not exist ".venv\Scripts\python.exe" (
  echo Creating Python virtual environment...
  py -3 -m venv .venv
  if errorlevel 1 goto failed
)

echo Installing/updating Python requirements...
".venv\Scripts\python.exe" -m pip install --upgrade pip
if errorlevel 1 goto failed
".venv\Scripts\python.exe" -m pip install -r requirements.txt
if errorlevel 1 goto failed

echo.
echo Server LAN URL: %WATERMUSIC_PUBLIC_URL%
echo Open this URL from devices on the event network.
echo Allow inbound TCP 8080 in Windows Firewall for the event subnet only.
echo Keep this window open while the karaoke server is running.
echo.
".venv\Scripts\python.exe" server.py
goto end

:failed
echo.
echo Setup failed. Check the error above.
pause
exit /b 1

:end
pause
endlocal
