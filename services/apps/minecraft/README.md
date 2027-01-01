# Minecraft Server — CABINmon (CABIN 2.1.9 + Cobblemon 1.5.2)

Optimized Compose stack running **CABINmon** (MC `1.20.1`, Forge `47.4.10`) on `lab`, synced from our private Packwiz modpack repository (`Petri-Hub/cabinmon`) via `PACKWIZ_URL`.

## How it works

- **Single source of truth (`PACKWIZ_URL`):** `itzg/minecraft-server:java17` boots with `TYPE=FORGE` and runs `packwiz-installer -s server` on every container start, installing only `both` + `server` mods (156 server JARs: CABIN 2.1.9 base + Cobblemon `1.5.2` + `ServerCore 1.5.2`, `Noisium 2.3.0`, `Chunky 1.3.146`, `spark 1.10.53`) and applying `config/cobblemon/main.json` automatically. All 26 client-only mods and resourcepacks are skipped on the server.
- **No CurseForge API key or manual mod list needed:** `AUTO_CURSEFORGE`, `CF_API_KEY`, `MODRINTH_PROJECTS`, and local `cobblemon.main.json` are replaced by `PACKWIZ_URL`.
- **JVM / GC:** Lean G1GC (`INIT_MEMORY=2G`, `MAX_MEMORY=4G`, no `AlwaysPreTouch`, `G1PeriodicGCInterval=60000`, `MALLOC_ARENA_MAX=2`, `memswap_limit: 5g`, `5G` cap, `cpus: '2.5'`).

## Updating the server after a modpack release

1. Publish a new `cabinmon` tag/release and update your static host (`MINECRAFT_PACKWIZ_URL`).
2. Restart the container (`docker compose restart minecraft`) — Packwiz automatically adds, updates, or removes changed mods/configs on boot.

## Pre-generating chunks (off-hours, watch thermals)

```bash
docker exec minecraft rcon-cli "chunky world minecraft:overworld"
docker exec minecraft rcon-cli "chunky center 0 0"
docker exec minecraft rcon-cli "chunky radius 1500"
docker exec minecraft rcon-cli "chunky start"
```

> Note: On the VAIO Ryzen 7 5700U host, sustained Chunky generation boosts active cores to ~98–100°C even with `cpus: '2.5'`. Pre-generate in shorter bursts (e.g. radius `1000`–`1500`) or pause with `chunky pause` if temps stay elevated.

## Client setup (Windows & Linux)

Share `cabinmon-prism.zip` from the `Petri-Hub/cabinmon` GitHub Release. Friends import the ZIP in **Prism Launcher 12** and click **Play** — Java 17 and all 178 client mods auto-sync on every launch, with `lab:27419` pre-filled in Multiplayer.
