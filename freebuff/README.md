# freebuff futtatása sandboxban


* run.sh      # Linux / macOS / Git Bash (ha a PATH-ban van a docker)
* run.cmd     # Windows CMD (PATH-ellenőrzéssel + setlocal)
* run.ps1     # Windows PowerShell (változós PATH-ellenőrzéssel)

A scriptet mindig a projektmappában állva kell meghívni.

Windows buktatók:

* Docker Desktop legyen elindítva (daemon-nak futnia kell)
* PowerShell tiltás esetén: powershell -ExecutionPolicy Bypass -File ...\run.ps1.
* Git Bashban a MSYS_NO_PATHCONV=1 / pwd -W

Linuxos buktatók:

* chmod +x run.sh
* A felhasználó nincs benne a docker csoportban.
