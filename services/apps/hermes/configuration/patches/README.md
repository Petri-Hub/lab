# Hermes patches

The tracked copies here are backups, not the startup source. The container's startup script, `03-apply-patches`, applies `/opt/data/patches/*.patch` from persistent storage on every boot. It skips a patch that is already in place and reports one that no longer fits. When upgrading Hermes, check each patch against the new image and update both copies if it needs rebasing.

Both patches fit Hermes v1.1.1 only, the version pinned in `compose.yml`. A boot that applied them logs `[patches] <name>: applied` twice. `DOES NOT FIT` means Hermes started without that patch.

## Upgrading Hermes

The first start of a new image can lose the Langfuse library: Hermes fails to rebuild its Python environment and falls back to one without it ([upstream issue](https://github.com/NousResearch/hermes-agent/issues/172750)). A second preparation run restores it. With the old container stopped and the data backed up, run this twice before starting the new one:

```bash
docker run --rm --init -v /home/lab/lab/storage/hermes/data:/opt/data nousresearch/hermes-agent:<version> true
```

The second run should log `dependency environment: rebuilt`, and later starts log `current`.

## hermes-media.patch

Lets an agent send files from its Modal sandbox to the chat. Upstream only fetches files for backends that declare a remote home folder, and Modal doesn't, so a `MEDIA:/root/...` path would never arrive. The patch declares it and picks the sandbox of the conversation that asked for the file.

It also adds `github-app.pem` and `sandbox/credentials/` to the files Hermes refuses to send.

To check it after an upgrade, ask Pepper for a file, an image and a video she creates in her sandbox. All three should arrive as attachments.

## hermes-vision-spill.patch

Lets a vision-capable model see images returned by tools on providers that reject images inside tool results, such as OpenCode Go. Without it, Lemon gets only a text description of his own Blender renders.

With the patch, the tool message stays text and its images travel in one user message right after it, which Go accepts. `vision_analyze` and `computer_use` also use this native path instead of the auxiliary text describer. It reads two keys under `agent:`:

- `vision_tool_image_spill: auto | on | off`. `auto` (the default) applies it only on providers that declare the limitation.
- `vision_tool_image_spill_max_images` caps the images per tool turn, at 4 by default.

To check it after an upgrade, ask Lemon to render something and describe a detail he could only know by seeing it. If a model treats the extra user message as a new request in the middle of a task, set the first key to `off`.

## Discord chat display

Quoting tool-progress lines and clearing them after a reply are not patches. They come from the [better-chat](https://github.com/Petri-Hub/hermes-better-chat) plugin, installed per profile. Quoting needs `quote_tool_progress: true` in the plugin's settings, and clearing needs `display.platforms.discord.cleanup_progress: true`. Only Lemon has the plugin.
