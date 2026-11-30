#!/usr/bin/env bash
set -eu
cd -- "$(dirname -- "$0")"
model="$PWD/models/nemotron.gguf"
server="$(find "$PWD/ubuntu" -type f -name llama-server -print -quit)"
if [[ ! -f "$model" || -z "$server" ]]; then echo 'Faltan archivos. Prepara la carpeta primero.'; exit 1; fi
if [[ ! -x "$server" ]]; then echo 'El ejecutable necesita permisos de ejecucion en una ubicacion autorizada.'; exit 1; fi
export LD_LIBRARY_PATH="$(dirname "$server"):${LD_LIBRARY_PATH:-}"
echo 'Abre http://127.0.0.1:8080 cuando el servidor este listo.'
exec "$server" -m "$model" --host 127.0.0.1 --port 8080 -c 4096 -ngl 0
