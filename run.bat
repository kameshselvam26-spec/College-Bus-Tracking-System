@echo off
if not exist bus_server.exe (
  echo bus_server.exe not found. Run build.bat first.
  pause
  exit /b 1
)
bus_server.exe 8080
pause
