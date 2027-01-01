# Futtatás sandboxban (Docker)
# Ennek a scriptnek a futtatása:
# .\run_freebuff.ps1
# Esetleg:
# powershell -ExecutionPolicy Bypass -File .\run-freebuff.ps1

$dockerBin = "C:\Program Files\Docker\Docker\resources\bin"
$dockerExe = Join-Path $dockerBin "docker.exe"

# Csak ha a docker.exe nincs a PATH-ban:
if (-not (Get-Command docker -ErrorAction SilentlyContinue) -and (Test-Path $dockerExe)) {
  $env:PATH = "$env:PATH;$dockerBin"
}

$workspace = (Get-Location).Path

docker run --rm -it `
  -v "${workspace}:/workspace" `
  -v freebuff-config:/root/.config/manicode `
  -w /workspace `
  node:22-bookworm-slim `
  sh -c "apt update && apt install -y --no-install-recommends git ca-certificates && npm i -g freebuff && freebuff"
