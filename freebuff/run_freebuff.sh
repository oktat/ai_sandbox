# Linuxon docker telepítése:
# sudo apt install docker.io

docker run --rm -it \
  -v "$(pwd)":/workspace \
  -v freebuff-config:/root/.config/manicode \
  -w /workspace \
  freebuff-sandbox:latest
