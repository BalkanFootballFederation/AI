#!/usr/bin/env bash
set -eu
cd -- "$(dirname -- "$0")"
root="$PWD"
model="$root/models/NVIDIA-Nemotron3-Nano-4B-Q4_K_M.gguf"
exe=$(find "$root/ubuntu" -type f -name llama-server -print -quit)
if [[ -z "$exe" || ! -f "$model" ]]; then echo 'Prepare the USB on Windows first.'; exit 1; fi
export LD_LIBRARY_PATH="$(dirname "$exe")${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
echo 'Open http://127.0.0.1:8080 when the server is ready.'
exec "$exe" -m "$model" --host 127.0.0.1 --port 8080 -c 4096 -ngl 0
