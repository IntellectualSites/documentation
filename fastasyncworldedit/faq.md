---
description: Answers to common questions about FAWE.
---

# FAQ

## Setup

### Which servers does FAWE support?

FAWE focuses on [Paper](https://papermc.io/), and we recommend using it. The supported Minecraft versions are listed on [Modrinth](https://modrinth.com/plugin/fastasyncworldedit).

Folia is not supported yet. You can follow the progress in [this pull request](https://github.com/IntellectualSites/FastAsyncWorldEdit/pull/2682).

### How do I switch from WorldEdit to FAWE?

FAWE is a replacement for WorldEdit, so do not install both. It does not read the `plugins/WorldEdit` folder, you have to copy the files you want to keep:

1. Stop the server and remove the WorldEdit jar from the `plugins` folder.
2. [Install FAWE](installation/installation.md) and start the server once, so that it creates its files. Then stop the server again.
3. Copy your schematics from `plugins/WorldEdit/schematics` to `plugins/FastAsyncWorldEdit/schematics`.
4. If you changed the `config.yml` of WorldEdit, apply the same changes to `plugins/FastAsyncWorldEdit/worldedit-config.yml`. The `config.yml` of FAWE contains [different settings](configuration/configuration.md).

Your permissions stay the same. For the commands that FAWE adds, see [Commands and Permissions](main-commands-and-permissions.md).

### Where are schematics saved?

In `plugins/FastAsyncWorldEdit/schematics`. You can change the folder with `saving.dir` in the `worldedit-config.yml`.

To give each player their own folder, set `paths.per-player-schematics` to `true` in the `config.yml`. The folders are named after the UUID of the player. Players can still load schematics from the main folder.

## Commands

### What is the syntax of `//copy`, `//paste`, `//move` and `//stack`?

`<...>` is a required argument, `[...]` is an optional one.

| Command | Description |
|---------|-------------|
| `//copy [-e] [-b] [-c] [-m <mask>]` | Copies the selection. Your position is the origin of the clipboard, with `-c` it is the center of the selection at its lowest y-level. |
| `//paste [-a] [-o] [-s] [-n] [-e] [-b] [-x] [-v] [-m <mask>]` | Pastes the clipboard relative to your position. |
| `//move [count] [direction] [replace] [-s] [-a] [-e] [-b] [-m <mask>]` | Moves the selection by `count` blocks and fills the old place with the pattern `replace`, by default air. |
| `//stack [count] [offset] [-s] [-a] [-e] [-b] [-r] [-m <mask>]` | Repeats the selection `count` times. |

| Flag | Description |
|------|-------------|
| `-a` | Skips air blocks |
| `-b` | Includes biomes |
| `-e` | Includes entities |
| `-m <mask>` | Only includes blocks that match the [mask](advanced-features/masks.md) |
| `-n` | `//paste`: Only selects the area, without pasting |
| `-o` | `//paste`: Pastes at the position the clipboard was copied from |
| `-r` | `//stack`: Measures the offset in blocks |
| `-s` | Selects the pasted or moved area, or the last copy of `//stack` |
| `-v` | `//paste`: Skips structure void blocks |
| `-x` | `//paste`: Removes the existing entities in the area |

### Can I paste at specific coordinates?

`//paste` has no argument for a position. Set the first position to the coordinates, and use it instead of your own position:

1. `//pos1 100,64,200`
2. `/toggleplace`
3. `//paste`

Run `/toggleplace` again to go back to your own position.

### Is the offset of `//stack` in blocks?

By default, it is multiplied by the size of the selection. `//stack 3 1,0,0` places three copies directly next to each other.

With `-r`, it is in blocks. `//stack -r 3 10,0,0` places a copy every 10 blocks. The offset must be at least as large as the selection in one direction, so that the copies do not overlap it.

### Can I use FAWE from the console?

Yes, but the console has no position. Choose a world first, and enter coordinates for the selection:

```text
//world world
//pos1 0,64,0
//pos2 20,80,20
//replace stone dirt
```

Commands that use your position, such as `//paste`, use the first position instead. Commands that need a player, such as `//hpos1` and brushes, are not available.

### How do I apply a mask to a brush?

Hold the item with the brush and use `/mask <mask>`. For example, `/mask grass_block` only changes grass blocks. Use `/mask` to remove it.

`//gmask <mask>` applies to all your edits instead. To check the blocks that are placed, use a [source mask](advanced-features/masks.md#source-masks).

## Limits and Regions

### How do I give a group its own limits?

Copy the `default` section below `limits` in the `config.yml`, give it a new name and change the values:

```yaml
limits:
  default:
    max-actions: 1
    max-changes: 50000000
    # all other settings
  builder:
    max-actions: 2
    max-changes: 50000
    max-radius: 100
    # all other settings
```

Then use `/fawe reload` and grant the permission `fawe.limit.builder`. See [Limits Settings](configuration/configuration.md#limits-settings) for all settings.

### Do region restrictions apply to `//undo` and `//redo`?

Yes. Players can only undo and redo changes in regions they have access to. To change this, set `restrict-history-to-regions` to `false` in the [limits](configuration/configuration.md#limits-settings).

The [region restrictions](permission/permissions.md#region-permissions) are enabled by default.
