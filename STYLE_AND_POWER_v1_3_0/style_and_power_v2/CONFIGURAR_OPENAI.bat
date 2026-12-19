@echo off
chcp 65001 >nul
title Configurar OpenAI - STYLE AND POWER
 echo ==========================================
 echo   CONFIGURAR OPENAI - STYLE AND POWER
 echo ==========================================
echo.
echo IMPORTANTE: usa una clave NUEVA. Si publicaste una clave en un chat,
echo revocala primero en https://platform.openai.com/api-keys
 echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $sec=Read-Host 'Pega tu nueva clave de OpenAI (entrada oculta)' -AsSecureString; $ptr=[Runtime.InteropServices.Marshal]::SecureStringToBSTR($sec); try { $key=[Runtime.InteropServices.Marshal]::PtrToStringBSTR($ptr); if ($key -notmatch '^sk-') { throw 'La clave no tiene el formato esperado de OpenAI (sk-).' }; $dir=Join-Path $env:APPDATA 'STYLE AND POWER'; New-Item -ItemType Directory -Force -Path $dir | Out-Null; $cfg=@{OPENAI_API_KEY=$key} | ConvertTo-Json; Set-Content -Path (Join-Path $dir 'config.json') -Value $cfg -Encoding UTF8; Write-Host 'Clave guardada localmente para la aplicacion de escritorio.' -ForegroundColor Green } finally { if ($ptr -ne [IntPtr]::Zero) {[Runtime.InteropServices.Marshal]::ZeroFreeBSTR($ptr)}; $key=$null; $sec=$null }"
if errorlevel 1 (
 echo No se pudo guardar la clave. Revisa el formato e intenta de nuevo.
 pause
 exit /b 1
)
echo.
echo Reinicia STYLE AND POWER para que el asesor IA utilice OpenAI.
pause
