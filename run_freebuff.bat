@echo off
REM A Docker Desktop legyen elindítva.
REM Futtatás sandboxban (Docker)
setlocal

set "DOCKER_BIN=C:\Program Files\Docker\Docker\resources\bin"
set "DOCKER_EXE=%DOCKER_BIN%\docker.exe"

REM Csak ha a docker.exe nincs a PATH-ban:
where docker >nul 2>&1
if errorlevel 1 if exist "%DOCKER_EXE%" (
  set "PATH=%PATH%;%DOCKER_BIN%"
)

docker run --rm -it ^
  -v "%CD%":/workspace ^
  -v freebuff-config:/root/.config/manicode ^
  -w /workspace ^
  freebuff-sandbox:latest

endlocal
