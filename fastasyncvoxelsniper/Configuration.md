---
description: Settings in the config.yml of FastAsyncVoxelSniper.
---

# Configuration

*Located in:* `/plugins/FastAsyncVoxelSniper/config.yml`

Restart the server to apply changes.

{% hint style="info" %}
`/vs reload` only applies `message-on-login-enabled`, `brush-size-warning-threshold`, and the default blocks, brush size, height and center. Players have to use `/d` before the new defaults are used. All other settings, including `brush-properties`, require a restart.

This command requires the permission `voxelsniper.admin`.
{% endhint %}

## General Settings

| Setting                          | Default                                      | Description                                                                                                                                       |
|----------------------------------|----------------------------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------|
| `config-version`                 | `7`                                          | The version of the config. Do not change this value.                                                                                              |
| `update-checker.enabled`         | `true`                                       | Whether to check for updates. Players with the permission `voxelsniper.admin` are notified when they join.                                                                                                                     |
| `update-checker.interval`        | `6`                                          | Hours between two update checks. The minimum is 6.                                                                                                |
| `message-on-login-enabled`       | `true`                                       | Shows players with the permission `voxelsniper.sniper` their current settings when they join.                                                     |
| `persist-sessions-on-logout`     | `true`                                       | Keeps the brush settings and [toolkits](./Commands.md#toolkits) of players when they leave. They are always lost when the server restarts.       |
| `default-block-material`         | `minecraft:air`                              | The default block for `/v`.                                                                                                                       |
| `default-replace-block-material` | `minecraft:air`                              | The default block for `/vr`.                                                                                                                      |
| `default-brush-size`             | `3`                                          | The default brush size.                                                                                                                           |
| `litesniper-max-brush-size`      | `7`                                          | The maximum brush size for players without the permission `voxelsniper.ignorelimitations`.                                                       |
| `litesniper-restricted-materials` | `minecraft:barrier`, `minecraft:bedrock`    | Blocks that cannot be used without the permission `voxelsniper.ignorelimitations`.                                                               |
| `brush-size-warning-threshold`   | `100`                                        | Shows a warning if the brush size is at least this value.                                                                                         |
| `default-voxel-height`           | `1`                                          | The default height for `/vh`.                                                                                                                     |
| `default-cylinder-center`        | `0`                                          | The default center for `/vc`.                                                                                                                     |

{% hint style="info" %}
Since version 3.3.0, `litesniper-restricted-materials` also applies to blocks within patterns, such as `50%stone,50%bedrock`. Blocks that are only known when the pattern is applied, such as the contents of a clipboard, are not detected.
{% endhint %}

## Brush Properties

The `brush-properties` section contains the default values and limits of the brushes, grouped by the name of the brush. You can list the names in game with `/vs brusheslong`.

```yaml
brush-properties:
    Biome:
        default-biome-type: minecraft:plains
    Set:
        selection-size-max: 5000000
```

* Settings that start with `default-` are used when a player selects the brush for the first time.
* Settings that end with `-min` or `-max` limit the values players can set, e.g. `depth-max` for `/b sc d [n]`.

These settings limit how many blocks a brush can change at once:

| Brush         | Setting                   | Default   | Description                                             |
|---------------|---------------------------|-----------|---------------------------------------------------------|
| `Copy Pasta`  | `block-limit`             | `10000`   | Maximum number of copied blocks                         |
| `Move`        | `max-block-count`         | `5000000` | Maximum number of moved blocks                          |
| `Set`         | `selection-size-max`      | `5000000` | Maximum size of the selection                           |
| `Shell Set`   | `max-size`                | `5000000` | Maximum size of the selection                           |
| `Stencil`     | `default-max-area-volume` | `5000000` | Maximum size of the selected area                       |
| `Stencil`     | `default-max-save-volume` | `50000`   | Maximum number of blocks in a saved stencil             |
| `Jockey`      | `entity-stack-limit`      | `50`      | Maximum number of stacked entities                      |

These are all other settings:

| Brush | Setting | Default | Description |
|-------|---------|---------|-------------|
| `Biome` | `default-biome-type` | `minecraft:plains` | Default biome |
| `Blob` | `growth-percent-min`, `growth-percent-max` | `1`, `9999` | Limits for `/b blob g [n]` |
| `Blob` | `default-growth-percent` | `1000` | Default growth percentage, where 100 is 1% |
| `Canyon`, `Canyon Selection` | `shift-level-min`, `shift-level-max` | `-54`, `60` | Limits for `/b ca y [n]` and `/b cas y [n]` |
| `Canyon`, `Canyon Selection` | `default-y-level` | `-54` | Default y-level the terrain is moved to |
| `Clone Stamp` | `default-stamp-type` | `DEFAULT` | Default mode: `DEFAULT`, `NO_AIR` or `FILL` |
| `Ellipse` | `scl-min`, `scl-max` | `1`, `9999` | Limits for both radii |
| `Ellipse` | `steps-min`, `steps-max` | `1`, `2000` | Limits for `/b el t [n]` |
| `Ellipse` | `default-x-scl`, `default-y-scl` | `10`, `10` | Default radii |
| `Ellipse` | `default-steps` | `200` | Default number of steps |
| `Entity` | `default-entity-type` | `minecraft:zombie` | Default entity |
| `Entity Removal` | `default-exemptions` | `Player`, `Hanging`, `NPC` | Entity classes that are not removed, with their full name, e.g. `org.bukkit.entity.Player` |
| `Flat Ocean` | `default-water-level` | `29` | Default water level |
| `Flat Ocean` | `default-floor-level` | `8` | Default floor level |
| `Generate Tree` | `default-leaf-type` | `minecraft:oak_leaves` | Default leaf type (`lt`) |
| `Generate Tree` | `default-wood-type` | `minecraft:oak_log` | Default wood type (`wt`) |
| `Generate Tree` | `default-thickness` | `1` | Default tree thickness (`tt`) |
| `Generate Tree` | `default-root-float` | `false` | Default root float (`rf`) |
| `Generate Tree` | `default-start-height` | `0` | Default starting height (`sh`) |
| `Generate Tree` | `default-root-length` | `9` | Default root length (`rl`) |
| `Generate Tree` | `default-slope-chance` | `40` | Default trunk slope chance (`ts`) |
| `Generate Tree` | `default-branch-length` | `8` | Default branch length (`bl`) |
| `Generate Tree` | `default-min-roots`, `default-max-roots` | `1`, `2` | Default amount of roots (`minr`, `maxr`) |
| `Generate Tree` | `default-height-min`, `default-height-max` | `14`, `18` | Default height (`minh`, `maxh`) |
| `Generate Tree` | `default-node-min`, `default-node-max` | `3`, `4` | Default leaf node size (`minl`, `maxl`) |
| `Heat Ray` | `required-obsidian-density` | `0.6` | Noise value from which blocks become obsidian |
| `Heat Ray` | `required-cobble-density` | `0.5` | Noise value from which blocks become cobblestone |
| `Heat Ray` | `required-fire-density` | `-0.25` | Noise value from which blocks become fire |
| `Heat Ray` | `required-air-density` | `0.0` | Noise value from which blocks are removed |
| `Heat Ray` | `default-octaves` | `5` | Default octaves (`oct`) |
| `Heat Ray` | `default-frequency` | `1.0` | Default frequency (`freq`) |
| `Heat Ray` | `default-amplitude` | `0.3` | Default amplitude (`amp`) |
| `Jagged Line` | `recursion-min`, `recursion-max` | `1`, `10` | Limits for `/b j r [n]` |
| `Jagged Line` | `default-recursion` | `3` | Default number of blocks placed for each block of the line |
| `Jagged Line` | `default-spread` | `3` | Default spread |
| `Jockey` | `default-jockey-type` | `NORMAL_ALL_ENTITIES` | Default [mode](./Entity-Brushes.md#the-jockey-brush) |
| `Ocean` | `water-level-min` | `12` | Lowest water level players can set |
| `Ocean` | `low-cut-level` | `12` | Lowest y-level of the sea floor |
| `Ocean` | `default-water-lever` | `63` | Default water level |
| `Overlay`, `Underlay`, `Splatter Overlay` | `default-depth` | `3` | Default depth |
| `Pull` | `default-pinch` | `1` | Default pinch |
| `Pull` | `default-bubble` | `0` | Default bubble |
| `Punish` | `default-punishment` | `FIRE` | Default [punishment](./Entity-Brushes.md#punish-brush) |
| `Punish` | `max-random-teleportation-range` | `400` | Size of the area for `randomtp`. Entities are teleported up to half of this distance on each axis. |
| `Scanner` | `depth-min`, `depth-max` | `1`, `64` | Limits for `/b sc d [n]` |
| `Scanner` | `default-depth` | `24` | Default depth |
| `Sign Overwrite` | `default-side` | `FRONT` | Default side: `FRONT` or `BACK` |
| `Spiral Staircase` | `default-sdirect` | `c` | Default direction: `c` or `cc` |
| `Spiral Staircase` | `default-sopen` | `n` | Default side the staircase opens to: `n`, `e`, `s` or `w` |
| Splatter brushes | `seed-percent-min`, `seed-percent-max` | `1`, `9999` | Limits for the seed percentage |
| Splatter brushes | `growth-percent-min`, `growth-percent-max` | `1`, `9999` | Limits for the growth percentage |
| Splatter brushes | `splatter-recursions-min`, `splatter-recursions-max` | `1`, `10` | Limits for the recursions |
| Splatter brushes | `default-seed-percent` | `1000` | Default seed percentage, where 100 is 1% |
| Splatter brushes | `default-growth-percent` | `1000` | Default growth percentage, where 100 is 1% |
| Splatter brushes | `default-splatter-recursions` | `3` | Default recursions |
| `Splatter Overlay` | `default-y-offset` | `0` | Default offset on the y-axis |
| `Three Point Circle` | `default-tolerance` | `DEFAULT` | Default mode: `DEFAULT`, `ACCURATE` or `SMOOTH` |
| `Tree Snipe` | `default-tree-type` | `TREE` | Default tree type |

"Splatter brushes" are `Splatter Ball`, `Splatter Disc`, `Splatter Voxel`, `Splatter Voxel Disc` and `Splatter Overlay`.

{% hint style="info" %}
Write decimal settings, such as those of the `Heat Ray` brush, with a decimal point, e.g. `1.0` instead of `1`. Otherwise, the default is used. Missing settings are added to the file when the server starts.
{% endhint %}

{% hint style="info" %}
Some names differ from what you might expect:

* The default water level of the `Ocean` brush is called `default-water-lever`.
* The default side of the `Sign Overwrite` brush is read from `default-side`, with `FRONT` or `BACK` as value. The entry `side` in the default config has no effect.
* `default-stair-type` of the `Spiral Staircase` brush has no effect. The type depends on the `/v` block.
* `default-paste-option` of the `Stencil` and `Stencil List` brushes has no effect. If no paste method is given, `fill` is used.
* `default-punish-level`, `default-punish-duration` and `infini-punish-size` of the `Punish` brush have no effect. The level and duration are set with `/vc` and `/vh`.
* The seed, growth and recursion settings only affect the splatter brushes and the growth percentage of the `Blob` brush. They are also listed for other brushes, such as `Ring` and `Ellipsoid`, where they have no effect.
{% endhint %}

## Messages and Translations

All messages can be changed in `/plugins/FastAsyncVoxelSniper/lang/strings.json`.

To add a language, copy its folder from the [translations](https://github.com/IntellectualSites/fastasyncvoxelsniper/tree/main/translations), for example `de`, into `/plugins/FastAsyncVoxelSniper/lang`. The file is then at `/plugins/FastAsyncVoxelSniper/lang/de/strings.json`. Players see the messages in the language of their Minecraft client if it is installed, and in English otherwise.

Every language file contains all messages. If you customized English ones, for example the prefix, change them in the language file too.

To update a language, replace its file with the latest version. Keep a copy if you customized any messages.

Restart the server to apply changes.

You can improve translations with a pull request. The [README](https://github.com/IntellectualSites/fastasyncvoxelsniper/tree/main/translations#readme) explains how.
