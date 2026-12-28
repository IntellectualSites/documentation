---
description: Tune the settings in the config.yml of FAWE for your server.
---

# Configuration

## Introduction

FAWE works well out of the box, but the `limits` and `queue` settings may be used to fine tune FAWE for your server. This page describes the settings in the `config.yml`. The file itself also contains a comment for most settings.

If you make setting changes and encounter problems with edit operations, return to the default setting values before additional fine-tuning attempts.  To reset the config.yml file, delete it and restart the server or reload FAWE using `/fawe reload`.

## Asynchronous Operation

WorldEdit by itself tries to finish each edit operation completely in memory before placing any blocks. WorldEdit also stores undo (history) blocks in memory, which increases memory requirements and with large edits, can cause the server to run out of memory and crash, or cause the edit to fail.

FAWE provides most of its speed improvements by running each edit operation in a separate asynchronous thread.  And it starts placing blocks in the world as soon as they are available rather than waiting for the operation to complete.  This lets the overall edit finish much faster. Also, since blocks are placed when available, they don't fill up memory.

FAWE may also be configured to store Undo (History) blocks on disk, which when used with the other improvements, enables FAWE to make unlimited sized edits with minimal impact.

## General Settings

| Setting                                               | Default | Description                                                                                                                                   |
|-------------------------------------------------------|---------|-----------------------------------------------------------------------------------------------------------------------------------------------|
| `region-restrictions`                                 | `true`  | Restricts WorldEdit to regions, e.g. of PlotSquared or WorldGuard. See [Region permissions](../permission/permissions.md#region-permissions). |
| `max-memory-percent`                                  | `95`    | Cancels edits of non-admins if the memory usage exceeds this percentage. Disable it with `100` or `-1`.                                       |
| `slower-memory-percent`                               | `80`    | Slows down some parts of an edit if the memory usage reaches this percentage, such as `queue.async-chunk-load-write`.                         |
| `general.unstuck-on-generate`                         | `true`  | Moves players out of the blocks if a generation command would bury them.                                                                      |
| `general.limit-unlimited-confirms`                    | `true`  | Whether large edits must also be confirmed by players with unlimited limits.                                                                  |
| `general.limit-unlimited-skips-creature-spawn-events` | `true`  | Skips creature spawn events for players with unlimited limits.                                                                                |

### Enabled Components

These settings are in the section `enabled-components`.

| Setting                         | Default | Description                                                                          |
|---------------------------------|---------|--------------------------------------------------------------------------------------|
| `commands`                      | `true`  | Enables the FAWE commands.                                                           |
| `debug`                         | `false` | Shows additional information in the console.                                         |
| `snapshot-update-notifications` | `true`  | Notifies you on startup about new snapshots.                                         |
| `release-update-notifications`  | `true`  | Notifies you on startup about new releases.                                          |
| `notify-update-ingame`          | `true`  | Also notifies players with the permission `fawe.admin` about updates when they join. |

### Paths

These settings are in the section `paths`.

| Setting                 | Default     | Description                                                                   |
|-------------------------|-------------|-------------------------------------------------------------------------------|
| `textures`              | `textures`  | Folder for Minecraft or mod jars, which FAWE uses to read the block textures. |
| `heightmap`             | `heightmap` | Folder for heightmaps.                                                        |
| `history`               | `history`   | Folder for the history.                                                       |
| `clipboard`             | `clipboard` | Folder for clipboards. Multiple servers can share the same folder.            |
| `per-player-schematics` | `false`     | Gives each player their own folder for schematics.                            |

## Region Restrictions

These settings are in the section `region-restrictions-options`. They only apply if `region-restrictions` is enabled, apart from `restrict-to-safe-range`.

| Setting                       | Default         | Description                                                                                                                                            |
|-------------------------------|-----------------|--------------------------------------------------------------------------------------------------------------------------------------------------------|
| `mode`                        | `MEMBER`        | Who can use WorldEdit in a region. `MEMBER` allows all players that are added to the region, `OWNER` only its owners.                                  |
| `allow-blacklists`            | `false`         | Allows region blacklists. Currently, this is only supported for WorldGuard.                                                                            |
| `worldguard-region-blacklist` | `false`         | Allows edits everywhere except in WorldGuard regions, e.g. for freebuild worlds. Requires `allow-blacklists`. Many regions may reduce the performance. |
| `exclusive-managers`          | `ExamplePlugin` | Plugins whose decision is final if they allow an edit. This may be useful for PlotSquared if you also use WorldGuard.                                  |
| `restrict-to-safe-range`      | `true`          | Prevents edits more than 30 million blocks away from the center of the world, as they may crash the server.                                            |

## Limits Settings

These settings limit the edits of players. The `default` group applies to everyone without another limit. See the *fawe.bypass* and *fawe.admin* [permissions](../permission/permissions.md) for more info.

To give players different limits, copy the `default` group, give it a new name, and grant the permission `fawe.limit.<name>`:

```yaml
limits:
  default:
    max-changes: 50000000
    # all other settings
  builder:
    max-changes: 100000000
    # all other settings
```

In this example, players with the permission `fawe.limit.builder` can change up to 100,000,000 blocks at once. If a player has the permission for multiple groups, the least restrictive value of each numeric limit is used. The permission `fawe.limit.unlimited` removes all limits.

For the settings that start with `max-` or `schem-`, `-1` means unlimited.

### Size Limits

| Setting                  | Default                     | Description                                                                                     |
|--------------------------|-----------------------------|-------------------------------------------------------------------------------------------------|
| `max-actions`            | `1`                         | Edits a player can run at the same time.                                                        |
| `max-changes`            | `50000000`                  | Blocks that can be changed, e.g. by `//set stone`.                                              |
| `max-checks`             | `50000000`                  | Blocks that can be checked, e.g. by `//count stone`.                                            |
| `max-fails`              | `50000000`                  | How often a change can fail, e.g. because the player has no access to the region.               |
| `max-iterations`         | `1000`                      | Iterations of brushes, e.g. of `//brush smooth`.                                                |
| `max-entities`           | `1337`                      | Entities in an edit.                                                                            |
| `max-blockstates`        | `1337`                      | Blocks with additional data in an edit, such as chests, signs or banners.                       |
| `max-radius`             | From `worldedit-config.yml` | Radius of commands, e.g. of `//sphere`.                                                         |
| `max-brush-radius`       | From `worldedit-config.yml` | Radius of brushes.                                                                              |
| `max-butcher-radius`     | From `worldedit-config.yml` | Radius of `/butcher`.                                                                           |
| `max-super-pickaxe-size` | From `worldedit-config.yml` | Size of the super pickaxe.                                                                      |
| `max-history-mb`         | `-1`                        | Size of the history of a player in megabytes. Older history is deleted.                         |
| `max-expression-ms`      | `50`                        | Milliseconds an expression can take, e.g. in `//calc`.                                          |
| `schem-file-size-limit`  | `-1`                        | Size of the schematics folder of a player in kilobytes. Requires `paths.per-player-schematics`. |
| `schem-file-num-limit`   | `-1`                        | Number of schematics of a player. Requires `paths.per-player-schematics`.                       |

### Behavior

| Setting                       | Default | Description                                                                                                                                          |
|-------------------------------|---------|------------------------------------------------------------------------------------------------------------------------------------------------------|
| `confirm-large`               | `true`  | Large edits of more than 2048 chunks must be confirmed.                                                                                              |
| `inventory-mode`              | `0`     | Whether blocks are taken from the inventory. `0` never uses the inventory, `1` uses it for removing and placing blocks, `2` only for placing blocks. |
| `fast-placement`              | `true`  | Places chunks instead of individual blocks. Disabling this reduces the performance.                                                                  |
| `speed-reduction`             | `0`     | Delays the placement of each block by this number of nanoseconds, e.g. for cinematic recordings.                                                     |
| `restrict-history-to-regions` | `true`  | Restricts undo and redo to regions the player has access to.                                                                                         |
| `skip-creature-spawn-events`  | `false` | Does not send creature spawn events for created entities.                                                                                            |
| `allow-legacy`                | `true`  | Allows numeric block IDs, e.g. `12:2`.                                                                                                               |

### Blocks

| Setting                       | Default                                                        | Description                                                                                                                                                                                                     |
|-------------------------------|----------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `disallowed-blocks`           | `minecraft:wheat`, `minecraft:fire`, `minecraft:redstone_wire` | Blocks that cannot be used. This can also be limited to specific states, e.g. `minecraft:conduit[waterlogged=true]`. Use `[]` for an empty list. The permission `worldedit.anyblock` does not bypass this list. |
| `universal-disallowed-blocks` | `true`                                                         | Also applies the `disallowed-blocks` of the `worldedit-config.yml` to all edits, e.g. when pasting a clipboard.                                                                                                 |
| `remap-properties`            | Empty                                                          | Block states that are changed in an edit, e.g. `waterlogged[true:false]` or `age[7:4,6:4,5:4]`.                                                                                                                 |
| `strip-nbt`                   | Empty                                                          | NBT tags that are removed from blocks, e.g. `Items`.                                                                                                                                                            |

## Queue Settings

FAWE runs each edit in separate threads, and collects the changed blocks in a queue that is grouped by chunks. This allows it to place whole chunks at once, instead of updating the light and sending packets for each block.

An edit does not have to be calculated completely before blocks are placed. Once its queue contains more chunks than *target-size*, and there are free threads, FAWE starts to place the oldest chunks of the queue. If the memory usage is too high, this happens earlier.

Some commands such as `//smooth` and `//deform` may change the same block multiple times, or depend on nearby blocks. If *target-size* is too small, chunks may be placed before they are final, which can lead to wrong results. A larger value uses more memory.

These settings are in the section `queue`.

| Setting                      | Default                  | Description                                                                                                                                                 |
|------------------------------|--------------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `parallel-threads`           | Number of processors     | Number of threads FAWE uses. This should equal the number of processors.                                                                                    |
| `target-size`                | 8 × processors           | Number of chunks in the queue before FAWE starts to place them. This should be at least 4 times as high as `parallel-threads`, and cannot be lower than it. |
| `thread-target-size-percent` | 200 / `parallel-threads` | Percentage of `target-size` that each thread uses in edits with multiple threads. A higher value is faster, but uses more memory. The maximum is 100.       |
| `extra-time-ms`              | `0`                      | Changes the time for placing chunks, from -50 to 50 milliseconds. A high value may cause lag, a low value slows down edits.                                 |
| `preload-chunk-count`        | `512`                    | Number of chunks that are loaded in advance. Requires Paper. A good value is 128 × GB of RAM / number of players that use WorldEdit at the same time.       |
| `async-chunk-load-write`     | `true`                   | Loads chunks for writing asynchronously. This is faster, but uses more memory. Disable it if the server runs out of memory.                                 |
| `pool`                       | `true`                   | Reuses objects in memory. This is faster, but uses more memory.                                                                                             |

The settings in `queue.progress` are meant to show players the progress of their edits, but are currently not implemented.

## History Settings

These settings are in the section `history`.

| Setting                 | Default  | Description                                                                                                                         |
|-------------------------|----------|-------------------------------------------------------------------------------------------------------------------------------------|
| `use-disk`              | `true`   | Saves the history on the disk. This needs less memory, and the history is kept after a restart.                                     |
| `use-database`          | `true`   | Saves a summary of the edits in a database. This is required for `//inspect` and rollbacks.                                         |
| `delete-after-days`     | `7`      | Deletes the history on the disk after this number of days.                                                                          |
| `delete-on-logout`      | `true`   | Deletes the history in the memory when a player leaves.                                                                             |
| `delete-disk-on-logout` | `false`  | Deletes the history on the disk when a player leaves.                                                                               |
| `store-redo`            | `true`   | Saves the data for `//redo`. This increases the size of the history by about 20%.                                                   |
| `enable-for-console`    | `true`   | Saves the history for other plugins that use WorldEdit. Disabling this is faster.                                                   |
| `combine-stages`        | `true`   | Records the history while placing the blocks. This is much faster.                                                                  |
| `send-before-history`   | `true`   | Does not wait for the history to be saved before a chunk is sent. Requires `combine-stages`.                                        |
| `compression-level`     | `3`      | Compression from `0` (none) to `9` (best). A higher level needs more CPU. Levels above 6 require ZSTD 1.4.8 or newer on the system. |
| `buffer-size`           | `531441` | Buffer size for the compression, from 64 to 33554432. A larger buffer compresses better, but uses more memory.                      |
| `small-edits`           | `false`  | Reduces the size of the history by about 10%. Only enable this if all edits are smaller than 4096x256x4096 blocks.                  |

## Clipboard Settings

These settings are in the section `clipboard`.

| Setting                      | Default | Description                                                                                                                                                 |
|------------------------------|---------|-------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `use-disk`                   | `true`  | Saves clipboards on the disk instead of in the memory. This is slightly slower.                                                                             |
| `compression-level`          | `1`     | Compression from `0` (none) to `17` (best). Levels above 6 require ZSTD 1.4.8 or newer on the system. This is not supported for clipboards on the disk yet. |
| `delete-after-days`          | `1`     | Deletes clipboards on the disk after this number of days.                                                                                                   |
| `delete-on-logout`           | `false` | Deletes the clipboard when a player leaves.                                                                                                                 |
| `save-clipboard-nbt-to-disk` | `true`  | Also saves NBT data on the disk. Requires `use-disk`.                                                                                                       |
| `lock-clipboard-file`        | `false` | Prevents other processes from using a clipboard file while FAWE uses it. This is useful if multiple servers share a clipboard folder.                       |

## Lighting Settings

These settings are in the section `lighting`.

| Setting                | Default | Description                                                                                                         |
|------------------------|---------|---------------------------------------------------------------------------------------------------------------------|
| `mode`                 | `1`     | `0` does not update the light, `1` updates changed blocks and light sources, `2` updates all blocks, which is slow. |
| `delay-packet-sending` | `true`  | Waits for the light before chunks are sent to players.                                                              |
| `async`                | `true`  | Updates the light asynchronously.                                                                                   |
| `remove-first`         | `true`  | Removes the existing light before it is updated.                                                                    |

## Web Settings

These settings are in the section `web`.

| Setting                      | Default                                     | Description                                                                                                                           |
|------------------------------|---------------------------------------------|---------------------------------------------------------------------------------------------------------------------------------------|
| `url`                        | `https://schem.intellectualsites.com/fawe/` | Web interface for clipboards.                                                                                                         |
| `arkitektonika-backend-url`  | `https://api.schematic.cloud/`              | Address of the [Arkitektonika](https://github.com/IntellectualSites/Arkitektonika) server.                                            |
| `arkitektonika-download-url` | `https://schematic.cloud/download/{key}`    | Link to download a schematic. `{key}` is replaced with its key.                                                                       |
| `arkitektonika-delete-url`   | `https://schematic.cloud/delete/{key}`      | Link to delete a schematic. `{key}` is replaced with its key.                                                                         |
| `max-image-load-time`        | `5`                                         | Seconds FAWE tries to load an image.                                                                                                  |
| `max-image-size`             | `8294400`                                   | Maximum size of an image in pixels (width × height).                                                                                  |
| `allowed-image-hosts`        | `i.imgur.com`                               | Websites images can be loaded from. `*` allows all websites, but this is not recommended, as manipulated images can crash the server. |

## Extent Settings

These settings are in the section `extent`.

| Setting           | Default                     | Description                                                                                     |
|-------------------|-----------------------------|-------------------------------------------------------------------------------------------------|
| `allowed-plugins` | `com.example.ExamplePlugin` | Plugins that do not cause a warning if they slow down edits. The warning tells you what to add. |
| `debug`           | `true`                      | Shows debug messages if other plugins modify edits.                                             |

## Experimental Settings

These settings are in the section `experimental`. Use them at your own risk.

| Setting                                  | Default | Description                                                                                                                      |
|------------------------------------------|---------|----------------------------------------------------------------------------------------------------------------------------------|
| `undo-batch-size`                        | `128`   | Number of changes an undo reads at once. `0` disables this.                                                                      |
| `persistent-brushes`                     | `true`  | Keeps brushes after a restart.                                                                                                   |
| `keep-entities-in-blocks`                | `true`  | Keeps entities that are inside of blocks after an edit. Requires `fast-placement`.                                               |
| `remove-entity-from-world-on-chunk-fail` | `true`  | Also tries to remove entities that have moved to another chunk.                                                                  |
| `improved-entity-edits`                  | `true`  | Also includes entities in chunks that were not loaded, e.g. when copying large areas.                                            |
| `allow-tick-fluids`                      | `false` | Lets fluids placed by FAWE flow. This may cause lag, and the changes cannot be undone.                                           |
| `dynamic-chunk-rendering`                | `-1`    | Increases the number of visible chunks dynamically. Requires Paper and a server view distance of 1, or 3 if entities are hidden. |
| `use-vector-api`                         | `false` | Uses the Java Vector API to speed up some operations.                                                                            |
| `other`                                  | `false` | Shows more debug messages for brushes and edits.                                                                                 |
| `anvil-queue-mode`                       | `false` | Obsolete. **Do not enable this, it can corrupt your world.**                                                                     |

## Tick Limiter

{% hint style="warning" %}
The tick limiter is deprecated and may not work correctly.
{% endhint %}

These settings are in the section `tick-limiter`. They limit falling blocks, physics and items, even if they are not caused by WorldEdit.

| Setting      | Default | Description                                                 |
|--------------|---------|-------------------------------------------------------------|
| `enabled`    | `false` | Enables the tick limiter.                                   |
| `interval`   | `20`    | Interval in ticks.                                          |
| `falling`    | `64`    | Falling blocks per interval and chunk.                      |
| `physics-ms` | `10`    | Milliseconds for physics per interval, except for redstone. |
| `items`      | `256`   | Spawned items per interval and chunk.                       |

## Messages and Translations

All messages can be changed in `/plugins/FastAsyncWorldEdit/lang/strings.json`.

To add a language, copy its folder from the [translations](https://github.com/IntellectualSites/FastAsyncWorldEdit/tree/main/translations), for example `de`, into `/plugins/FastAsyncWorldEdit/lang`. The file is then at `/plugins/FastAsyncWorldEdit/lang/de/strings.json`. Players see the messages in the language of their Minecraft client if it is installed, and in English otherwise.

Every language file contains all messages. If you customized English ones, for example the prefix, change them in the language file too.

To update a language, replace its file with the latest version. Keep a copy if you customized any messages.

Restart the server to apply changes.

You can improve translations with a pull request. The [README](https://github.com/IntellectualSites/FastAsyncWorldEdit/tree/main/translations#readme) explains how.
