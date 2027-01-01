docker run --rm -it \
  -v "$(pwd)":/workspace \
  -v freebuff-config:/root/.config/manicode \
  -w /workspace \
  node:22-bookworm-slim \
  sh -c "apt update && apt install -y --no-install-recommends git && npm i -g freebuff && freebuff"

