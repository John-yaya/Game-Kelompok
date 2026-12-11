@echo off
chcp 65001 >nul
title Rally Hutan Ceria dan Misi Galaksi
cd /d "%~dp0"

rem Cari Node.js: di PATH, atau di folder node-portable milik pengguna
where node >nul 2>nul
if errorlevel 1 (
  for /d %%D in ("%USERPROFILE%\node-portable\node-v*") do set "PATH=%%~fD;%PATH%"
)
where node >nul 2>nul
if errorlevel 1 (
  echo.
  echo  Node.js belum terpasang di komputer ini.
  echo  Unduh versi LTS dari https://nodejs.org lalu pasang, kemudian jalankan berkas ini lagi.
  echo.
  pause
  exit /b 1
)

if not exist node_modules (
  echo  Memasang kebutuhan game, sekali saja, butuh internet...
  call npm install --omit=dev
)

node launcher.js
echo.
pause
