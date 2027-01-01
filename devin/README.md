# Devin AI Sandbox

## Build

```bash
docker build -t devin-sandbox:latest .
```

## Run

Osztott használat esetén a devin-config rész hagyjuk ki!
Ebben az esetben minden indításnál be kell jelentkezni.
De ha webes felületen be vagyunk jelentkezve, akkor gyorsan megy.

Linux/macOS/Git Bash:

```bash
docker run --rm -it \
  -v "$(pwd)":/workspace \
  -v devin-config:/root/.config/devin \
  -w /workspace \
  devin-sandbox:latest
```

Windows CMD:

```cmd
docker run --rm -it ^
  -v "%cd%":/workspace ^
  -v devin-config:/root/.config/devin ^
  -w /workspace ^
  devin-sandbox:latest
```

Windows PowerShell:

```powershell
docker run --rm -it `
  -v "${PWD}":/workspace `
  -v devin-config:/root/.config/devin `
  -w /workspace `
  devin-sandbox:latest
```
