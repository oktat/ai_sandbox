# GitBash számára
# Ellenőrzés
# MSYS_NO_PATHCONV=1 echo /workspace
# Erre azért lehet szükség mert a GitBash átírja 
# az útvonalat. Az 1 értékkel erről lebeszéljük.
# Ha útvonalba kell állítani a docker parancsot:
# export PATH="$PATH:/c/Program Files/Docker/Docker/resources/bin"
# Igazítsuk saját útvonalhoz.

MSYS_NO_PATHCONV=1 docker run --rm -it \
  -v "$(pwd)":/workspace \
  -v freebuff-config:/root/.config/manicode \
  -w /workspace \
  freebuff-sandbox:latest
