

docker run --rm -it \
  -v "$(pwd)":/workspace \
  -v devin-config:/root/.config/devin \
  -w /workspace \
  devin-sandbox:latest

