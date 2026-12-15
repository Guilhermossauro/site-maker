@echo off
rem Abre o Site Maker Studio.
rem Instalado pelo instalador: usa o Electron que vem junto (studio\runtime). Sem ele, usa o npm (na primeira vez baixa o Electron, 1-2 minutos).
cd /d "%~dp0studio"
if exist "runtime\Site Maker Studio.exe" (
  start "" "runtime\Site Maker Studio.exe"
  exit /b
)
if not exist node_modules (
  echo Instalando o Studio pela primeira vez...
  call npm install || pause
)
call npm start
