$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
foreach ($d in @('models','windows','ubuntu')) { New-Item -ItemType Directory -Force $d | Out-Null }
$tag = 'b10896'
$base = "https://github.com/ggml-org/llama.cpp/releases/download/$tag"
foreach ($target in @('windows','ubuntu')) {
  if ($target -eq 'windows') { $asset = "llama-$tag-bin-win-cpu-x64.zip" } else { $asset = "llama-$tag-bin-ubuntu-x64.tar.gz" }
  $tmp = Join-Path $env:TEMP $asset
  Write-Host "Downloading $target ($asset)..."
  & curl.exe -fL --retry 3 "$base/$asset" -o $tmp
  if ($LASTEXITCODE -ne 0) { throw 'Download failed' }
  if ($target -eq 'windows') { Expand-Archive -Path $tmp -DestinationPath $target -Force } else { & tar.exe -xzf $tmp -C $target; if ($LASTEXITCODE -ne 0) { throw 'Extraction failed' } }
  Remove-Item $tmp
}
$name='NVIDIA-Nemotron3-Nano-4B-Q4_K_M.gguf'
$url="https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Nano-4B-GGUF/resolve/main/$name"
if (!(Test-Path "models/$name")) {
 Write-Host 'Downloading Nemotron model...'
 & curl.exe -fL --retry 3 -C - $url -o "models/$name.part"
 if ($LASTEXITCODE -ne 0) { throw 'Model download failed. Run preparation again.' }
 Move-Item "models/$name.part" "models/$name"
}
Write-Host 'READY. You can now use the USB offline.'
