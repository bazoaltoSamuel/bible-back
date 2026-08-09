@echo off
setlocal enabledelayedexpansion

REM ====================================================================
REM  Biblia - Iglesia Jesucristo La Vid Verdadera
REM  Levanta backend y frontend y abre el navegador.
REM
REM  Este archivo vive DENTRO de la carpeta del backend y busca el
REM  frontend entre las carpetas hermanas, porque en cada maquina estan
REM  nombradas distinto (bible_front, bible-app-new, ...).
REM
REM  Requiere Node.js y MySQL instalados.
REM ====================================================================

title Biblia - Arranque

REM --- Si la deteccion automatica falla, escribe aqui la ruta completa
REM     del frontend y descomenta la linea. Ejemplo:
REM set "FRONT=C:\Users\Israel\Desktop\samuel\bible-app-new"

set "BACK=%~dp0"
if "%BACK:~-1%"=="\" set "BACK=%BACK:~0,-1%"

for %%P in ("%BACK%\..") do set "PADRE=%%~fP"

if not defined FRONT (
  for %%N in (bible-app-new bible_front bible-front bible_app_new bible-app bible_app_front) do (
    if not defined FRONT if exist "%PADRE%\%%N\package.json" set "FRONT=%PADRE%\%%N"
  )
)

if not defined FRONT (
  echo.
  echo   ERROR: no encontre la carpeta del frontend.
  echo.
  echo   Busque dentro de:
  echo     %PADRE%
  echo   estos nombres: bible-app-new, bible_front, bible-front,
  echo                  bible_app_new, bible-app, bible_app_front
  echo.
  echo   Solucion: abre este archivo con el Bloc de notas y escribe la
  echo   ruta real en la linea que dice  set "FRONT=..."
  echo.
  pause
  exit /b 1
)

if not exist "%BACK%\package.json" (
  echo.
  echo   ERROR: no encontre package.json en el backend:
  echo     %BACK%
  echo.
  pause
  exit /b 1
)

echo.
echo   Backend:  %BACK%
echo   Frontend: %FRONT%
echo.

echo   Iniciando backend...
start "Biblia - Backend" /min cmd /k "cd /d "%BACK%" && npm run start:dev"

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
timeout /t 5 /nobreak >nul
