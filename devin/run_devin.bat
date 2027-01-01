

docker run --rm -it ^
  -v "%CD%":/workspace ^
  -v devin-config:/root/.config/devin ^
  -w /workspace ^
  devin-sandbox:latest

