# Hermes patches

The tracked copies here are backups, not the startup source. The container's startup script, `03-apply-patches`, applies `/opt/data/patches/*.patch` from persistent storage on every boot. It skips a patch that is already in place and reports one that no longer fits. When upgrading Hermes, check each patch against the new image and update both copies if it needs rebasing.

## hermes-media.patch

The live patch, rebased against the Hermes image used on 2026-11-10. It enables Modal sandbox file delivery and protects credential paths. The Telegram delivery test succeeded with this patch active.

## hermes-vision-spill.patch

Lets a vision-capable model see images returned by tools on providers that reject images inside tool results, such as OpenCode Go. Lemon runs `deepseek-v4.1-flash` on Go, so without it he gets only a text description of his own Blender renders.

With the patch, the tool message stays text and its images travel in one user message right after it, which Go accepts. `vision_analyze` and `computer_use` also use this native path instead of the auxiliary text describer. It adds two keys under `agent:`:

- `vision_tool_image_spill: auto | on | off`. `auto` (the default) applies it only on providers that declare the limitation.
- `vision_tool_image_spill_max_images` caps the images per tool turn, at 4 by default.

It is rebased onto Hermes v0.23.1 (upstream `3b421578`), the live image on 2026-12-16, and `git apply --check` passed inside the running container. Its tests are on the `feat/vision-tool-image-spill-live` branch of the Hermes clone, not in this patch. It has not run against a live model: DeepSeek's thinking mode may treat the user message arriving mid-task as a new turn, so the first live session needs watching.

## Discord chat display

Quoting tool-progress lines and clearing them after a reply are not patches. They come from the [better-chat](https://github.com/Petri-Hub/hermes-better-chat) plugin, installed per profile. Quoting needs `quote_tool_progress: true` in the plugin's settings, and clearing needs `display.platforms.discord.cleanup_progress: true`. Only Lemon has the plugin.
