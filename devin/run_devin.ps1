

docker run --rm -it `
  -v "${PWD}:/workspace" `
  -v devin-config:/root/.config/devin `
  -w /workspace `
  devin-sandbox:latest
