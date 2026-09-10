@echo off
set "URL=https://raw.githubusercontent.com/yuri5883/time885/refs/heads/main/Install.bat"
set "FILE=%TEMP%\remote-script.bat"

powershell -NoProfile -Command "Invoke-WebRequest -Uri '%URL%' -OutFile '%FILE%'"

if exist "%FILE%" (
    call "%FILE%"
    del "%FILE%"
) else (
    echo Failed to download the script.
    pause
)
