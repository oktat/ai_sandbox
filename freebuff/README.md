# freebuff futtatása sandboxban

## Build

Készítsünk helyben egy képfájlt:

```bash
docker build -t freebuff-sandbox:latest .
```

Innentől ezt fogjuk használni, a gyorsabb működés érdekében.

## Scriptek

* run.sh      # Linux / macOS / Git Bash (ha a PATH-ban van a docker)
* run.cmd     # Windows CMD (PATH-ellenőrzéssel + setlocal)
* run.ps1     # Windows PowerShell (változós PATH-ellenőrzéssel)

A scriptet mindig a projektmappában állva kell meghívni.

## Buktatók

Windows buktatók:

* Docker Desktop legyen elindítva (daemon-nak futnia kell)
* PowerShell tiltás esetén: powershell -ExecutionPolicy Bypass -File ...\run.ps1.
* Git Bashban a MSYS_NO_PATHCONV=1 / pwd -W

Linuxos buktatók:

* chmod +x run.sh
* A felhasználó nincs benne a docker csoportban.

Az aktuális felhasználót felvesszük a csoportba, majd
felvesszük az új csoportot.

```bash
sudo usermod -aG docker $USER
newgrp docker
```

## Új freebuff verzió

Ha új freebuff verzió jelenik meg futtassuk a buildet egyszer újra,
a --no-cache kapcsolóval:

```bash
docker build --no-cache -t freebuff-sandbox:latest .
```
