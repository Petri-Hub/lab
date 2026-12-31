# Minecraft Server — CABIN 2.1.9 (MC 1.20.1 Forge)

Optimized Compose stack for **Create: Above & Beyond In Newer (`CABIN 2.1.9`, Forge `47.4.10`)** on `lab`, with an optional 1-line toggle for **Cobblemon `1.5.2`**.

## What changed vs. 1.16.5 stock

- **Pack:** Migrated from 1.16.5 CA&B v1.3 to 1.20.1 `CABIN 2.1.9` (full 4-chapter Create endgame + Ad Astra Moon rocket, shipping ModernFix, FerriteCore, Radium Reforged, AllTheLeaks, Smooth Chunk Save, Embeddium, ImmediatelyFast, Create 6 + Flywheel 1.0.5).
- **JVM / GC:** `itzg/minecraft-server:java17` with Lean G1GC (`INIT_MEMORY=2G`, `MAX_MEMORY=4G`, no `AlwaysPreTouch`, `G1PeriodicGCInterval=60000`, `MALLOC_ARENA_MAX=2`, `memswap_limit: 5g`, `5G` cap). Measured peak dropped from `5.60 GiB` (1.16.5 stock) to `3.41 GiB` (pure CABIN) / `4.23 GiB` (CABIN + Cobblemon).
- **Server-only add-ons:** `ServerCore 1.5.2`, `Noisium 2.3.0`, `Chunky 1.3.146`, `spark 1.10.53-forge` (no client install required).

## Enabling Track C (Cobblemon 1.5.2)

1. In `.env`, uncomment the `MINECRAFT_MODRINTH_PROJECTS` line that includes `cobblemon:vm5zUZAg`.
2. After first boot generates `storage/minecraft/config/cobblemon/main.json`, merge the 2 invisible backend overrides in `cobblemon.main.json` (`pokemonSaveIntervalSeconds`, `pastureBlockUpdateTicks` — keeps wild spawning 100% vanilla) and restart the container (Cobblemon 1.5.2 does not support live config reload).
3. Every player must drop `Cobblemon-forge-1.5.2+1.20.1.jar` into their CABIN 2.1.9 client `mods/` folder (CABIN already ships Kotlin for Forge `4.12.0`).

## Pre-generating chunks (off-hours, watch thermals)

```bash
docker exec minecraft rcon-cli "chunky world minecraft:overworld"
docker exec minecraft rcon-cli "chunky center 0 0"
docker exec minecraft rcon-cli "chunky radius 1500"
docker exec minecraft rcon-cli "chunky start"
```

> Note: On the VAIO Ryzen 7 5700U host, sustained Chunky generation boosts active cores to ~98–100°C even with `cpus: '2.5'`. Pre-generate in shorter bursts (e.g. radius `1000`–`1500`) or pause with `chunky pause` if temps stay elevated.

## Client FPS checklist (Petri & friends)

Install **CABIN 2.1.9** (CurseForge / Prism Launcher, Java 17, `6G` heap `-XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=50`), then:
1. Add `entityculling-forge-1.12.3-mc1.20.1.jar` (CABIN ships its config, not the jar) and optionally `BadOptimizations-3.0.3-1.20.1.jar`.
2. **AMD Radeon GPUs (RX 6600 / Mesa RadeonSI):** set `backend = "flywheel:instancing"` in `config/flywheel-client.toml` to avoid the known AMD OpenGL crash/missing-geometry path in Flywheel's default `indirect` backend.
3. For Track C, add `Cobblemon-forge-1.5.2+1.20.1.jar`.
