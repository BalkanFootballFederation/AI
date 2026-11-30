@echo off
setlocal
cd /d "%~dp0"
for %%D in (windows ubuntu models downloads) do if not exist "%%D" mkdir "%%D"
curl.exe -fL --retry 3 -o downloads\windows.zip https://github.com/ggml-org/llama.cpp/releases/download/b12774/llama-b12774-bin-win-cpu-x64.zip || goto fail
curl.exe -fL --retry 3 -o downloads\ubuntu.tar.gz https://github.com/ggml-org/llama.cpp/releases/download/b12774/llama-b12774-bin-ubuntu-x64.tar.gz || goto fail
tar.exe -xf downloads\windows.zip -C windows || goto fail
echo Ubuntu: archivo comprimido guardado para extraer en Linux.
curl.exe -fL --retry 3 -o models\nemotron.gguf.part https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Nano-4B-GGUF/resolve/main/NVIDIA-Nemotron3-Nano-4B-Q4_K_M.gguf || goto fail
move /y models\nemotron.gguf.part models\nemotron.gguf || goto fail
echo READY
pause
exit /b 0
:fail
echo ERROR - Revisa el mensaje anterior.
pause
exit /b 1
