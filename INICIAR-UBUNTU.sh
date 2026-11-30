#!/usr/bin/env bash
set -eu
cd -- "$(dirname -- "$0")"
model="$PWD/models/nemotron.gguf"
archive="$PWD/downloads/ubuntu.tar.gz"
if [[ ! -f "$model" || ! -f "$archive" ]]; then
 echo "Faltan archivos. Ejecuta PREPARAR-WINDOWS.bat primero."; exit 1
fi
echo "Se extraera llama.cpp temporalmente en tu carpeta personal."
echo "Continua solo si tienes permiso para ejecutar este programa en el equipo."
read -r -p "Continuar [s/N]? " answer
[[ "$answer" == s || "$answer" == S ]] || exit 0
runtime="$(mktemp -d "$HOME/nemotron-runtime.XXXXXXXX")"
trap 'rm -rf -- "$runtime"' EXIT
tar -xzf "$archive" -C "$runtime"
server="$(find "$runtime" -type f -name llama-server -print -quit)"
if [[ -z "$server" || ! -x "$server" ]]; then echo "No se encontro el ejecutable compatible."; exit 1; fi
export LD_LIBRARY_PATH="$(dirname "$server"):${LD_LIBRARY_PATH:-}"
echo "Abre http://127.0.0.1:8080 cuando el servidor este listo."
"$server" -m "$model" --host 127.0.0.1 --port 8080 -c 4096 -ngl 0
