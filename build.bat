@echo off
setlocal
where gcc >nul 2>nul
if errorlevel 1 (
  echo GCC was not found. Install MinGW-w64 or MSYS2 UCRT64 and add gcc to PATH.
  pause
  exit /b 1
)
gcc -std=c11 -O2 -Wall -Wextra backend\server.c -o bus_server.exe -lsqlite3 -lws2_32
if errorlevel 1 (
  echo Build failed. Make sure the SQLite development headers and library are installed.
  pause
  exit /b 1
)
echo Build successful: bus_server.exe
pause
