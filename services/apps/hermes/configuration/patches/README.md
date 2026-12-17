# Hermes patches

The tracked copies here are backups, not the startup source. The container's startup script, `03-apply-patches`, applies `/opt/data/patches/*.patch` from persistent storage on every boot. It skips a patch that is already in place and reports one that no longer fits. When upgrading Hermes, check each patch against the new image and update both copies if it needs rebasing.

## hermes-discord-delete.patch

Lets Hermes delete its own messages on Discord, which `display.cleanup_progress` needs to remove tool-progress messages after a reply. Without it, Hermes turns that setting off on Discord. The setting is chosen per profile.

It is a backport of `DiscordMediaMixin.delete_message` from Hermes v0.23.2, unchanged, onto v0.23.1. Drop it when the image moves to v0.23.2 or later.

## hermes-discord-quote.patch

Shows Hermes' tool-progress lines on Discord as one block quote (every line prefixed with `> `), so they read apart from the agent's own words. Hermes has no setting for this. The change is in `gateway/run_turn_progress.py`: the two places that send or edit a progress bubble run the text through `_quote_progress`, which only acts when the platform is Discord. Terminal code blocks stay intact because each of their lines is prefixed too.

It applies to every profile in the container, since the source is shared. It is a trial: drop it by deleting the file from `/opt/data/patches` and recreating the container.

## hermes-media.patch

The live patch, rebased against the Hermes image used on 2026-11-10. It enables Modal sandbox file delivery and protects credential paths. The Telegram delivery test succeeded with this patch active.

## hermes-vision-spill.patch

Lets a vision-capable model see images returned by tools on providers that reject images inside tool results, such as OpenCode Go. Lemon runs `deepseek-v4.1-flash` on Go, so without it he gets only a text description of his own Blender renders.

With the patch, the tool message stays text and its images travel in one user message right after it, which Go accepts. `vision_analyze` and `computer_use` also use this native path instead of the auxiliary text describer. It adds two keys under `agent:`:

- `vision_tool_image_spill: auto | on | off`. `auto` (the default) applies it only on providers that declare the limitation.
- `vision_tool_image_spill_max_images` caps the images per tool turn, at 4 by default.

It is rebased onto Hermes v0.23.1 (upstream `3b421578`), the live image on 2026-12-16, and `git apply --check` passed inside the running container. Its tests are on the `feat/vision-tool-image-spill-live` branch of the Hermes clone, not in this patch. It has not run against a live model: DeepSeek's thinking mode may treat the user message arriving mid-task as a new turn, so the first live session needs watching.
