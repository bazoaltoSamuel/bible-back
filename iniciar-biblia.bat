@echo off
REM ====================================================================
REM  Biblia - Iglesia Jesucristo La Vid Verdadera
REM  Levanta backend y frontend y abre el navegador.
REM
REM  Requiere:
REM    - Node.js y MySQL instalados en esta maquina
REM    - bible_front clonado AL LADO de bible-back, por ejemplo:
REM        ...\startups\bible-back
REM        ...\startups\bible_front
REM ====================================================================

title Biblia - Arranque

set "RAIZ=%~dp0.."
set "FRONT=%RAIZ%\bible_front"

if not exist "%FRONT%\package.json" (
  echo.
  echo   ERROR: no se encontro el frontend en:
  echo     %FRONT%
  echo.
  echo   Clona bible_front al lado de bible-back y vuelve a intentar.
  echo.
  pause
  exit /b 1
)

echo.
echo   Iniciando backend...
start "Biblia - Backend" /min cmd /k "cd /d "%~dp0" && npm run start:dev"

echo   Iniciando frontend...
start "Biblia - Frontend" /min cmd /k "cd /d "%FRONT%" && npm run dev"

echo.
echo   Esperando a que levanten los servidores...
timeout /t 12 /nobreak >nul

start http://localhost:8080/buscar

echo.
echo   Listo. Las dos ventanas quedan minimizadas en la barra de tareas.
echo   Para apagar todo, cierralas.
echo.
timeout /t 4 /nobreak >nul
