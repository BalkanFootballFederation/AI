@echo off
cd /d "%~dp0"
set "EXE="
for /r windows %%F in (llama-server.exe) do if exist "%%F" set "EXE=%%F"
if not defined EXE (echo Run PREPARAR-WINDOWS.bat first. & pause & exit /b 1)
if not exist "models\NVIDIA-Nemotron3-Nano-4B-Q4_K_M.gguf" (echo Model missing. & pause & exit /b 1)
start "" http://127.0.0.1:8080
"%EXE%" -m "%~dp0models\NVIDIA-Nemotron3-Nano-4B-Q4_K_M.gguf" --host 127.0.0.1 --port 8080 -c 4096 -ngl 0
pause
