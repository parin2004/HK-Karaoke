@echo off
setlocal
cd /d "%~dp0"

where py >nul 2>nul
if errorlevel 1 (
  echo Python Launcher not found. Install Python 3.10+ from https://www.python.org/downloads/windows/
  echo During setup, enable "Add Python to PATH".
  pause
  exit /b 1
)

if not exist "%LOCALAPPDATA%\HankhaKaraoke" mkdir "%LOCALAPPDATA%\HankhaKaraoke"
if not exist "%LOCALAPPDATA%\HankhaKaraoke\state" mkdir "%LOCALAPPDATA%\HankhaKaraoke\state"

set WATERMUSIC_HOST=127.0.0.1
set WATERMUSIC_PORT=8080
if not defined WATERMUSIC_PUBLIC_URL set WATERMUSIC_PUBLIC_URL=http://localhost:8080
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
echo Hankha Karaoke backend starting on http://127.0.0.1:8080
echo Public URL configured as: %WATERMUSIC_PUBLIC_URL%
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
