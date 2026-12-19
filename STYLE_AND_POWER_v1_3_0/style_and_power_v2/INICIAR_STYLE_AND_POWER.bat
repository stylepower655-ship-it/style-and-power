@echo off
chcp 65001 >nul
title STYLE AND POWER
cd /d "%~dp0"
echo ==========================================
echo       STYLE AND POWER - INICIO
echo ==========================================
where node >nul 2>nul
if errorlevel 1 (
  echo No se encontro Node.js. Instala Node.js LTS desde https://nodejs.org/
  pause
  exit /b 1
)
if not exist ".env" (
  copy ".env.example" ".env" >nul
)
findstr /C:"CAMBIA_ESTO" /C:"REEMPLAZAR_POR_UN_SECRETO" .env >nul
if not errorlevel 1 (
  echo Generando un secreto seguro para las sesiones...
  for /f %%i in ('powershell -NoProfile -Command "[Convert]::ToBase64String((1..48 | ForEach-Object {Get-Random -Minimum 0 -Maximum 256} | ForEach-Object {[byte]$_})) -replace '[+/=]',''"') do set "JWTNEW=%%i"
  if not defined JWTNEW (
    echo No se pudo generar JWT_SECRET. Instala PowerShell 7 o edita .env manualmente.
    pause
    exit /b 1
  )
  powershell -NoProfile -Command "$p='.env'; $s=Get-Content $p -Raw; $s=$s -replace '(?m)^JWT_SECRET=.*$', ('JWT_SECRET=' + $env:JWTNEW); Set-Content -Path $p -Value $s -Encoding ASCII"
  if errorlevel 1 (
    echo No se pudo guardar JWT_SECRET en .env.
    pause
    exit /b 1
  )
  echo Se configuro un secreto privado para esta instalacion.
)
if not exist "node_modules" (
  echo Instalando dependencias. Esto puede tardar unos minutos...
  call npm install
  if errorlevel 1 (
    echo Error instalando dependencias.
    pause
    exit /b 1
  )
)
rem Cargar la clave local de OpenAI configurada desde CONFIGURAR_OPENAI.bat
for /f "usebackq delims=" %%K in (`powershell -NoProfile -Command "$f=Join-Path $env:APPDATA 'STYLE AND POWER\config.json'; if(Test-Path $f){(Get-Content $f -Raw | ConvertFrom-Json).OPENAI_API_KEY}"`) do set "OPENAI_API_KEY=%%K"
echo Iniciando servidor...
start "" http://localhost:3000
call npm start
pause
