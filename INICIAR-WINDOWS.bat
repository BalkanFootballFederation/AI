@echo off
setlocal
cd /d "%~dp0"
if not exist "models\nemotron.gguf" goto fail
set "SERVER="
for /r windows %%F in (llama-server.exe) do if exist "%%F" set "SERVER=%%F"
if not defined SERVER goto fail
echo Abre http://127.0.0.1:8080 cuando el servidor este listo.
"%SERVER%" -m "%CD%\models\nemotron.gguf" --host 127.0.0.1 --port 8080 -c 4096 -ngl 0
pause
exit /b
:fail
echo Faltan archivos. Ejecuta PREPARAR-WINDOWS.bat primero.
pause
exit /b 1
