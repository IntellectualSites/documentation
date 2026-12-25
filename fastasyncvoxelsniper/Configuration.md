# Configuration

*Located in:* `/plugins/FastAsyncVoxelSniper/config.yml`

Use `/vs reload` to apply changes. This requires the permission `voxelsniper.admin`.

## General Settings

| Setting                          | Default                                      | Description                                                                                                                                       |
|----------------------------------|----------------------------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------|
| `config-version`                 | `7`                                          | The version of the config. Do not change this value.                                                                                              |
| `update-checker.enabled`         | `true`                                       | Whether to check for updates.                                                                                                                     |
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

{% hint style="info" %}
Some names differ from what you might expect:

* The default water level of the `Ocean` brush is called `default-water-lever`.
* The default side of the `Sign Overwrite` brush is read from `default-side`, with `FRONT` or `BACK` as value. The entry `side` in the default config has no effect.
* `default-stair-type` of the `Spiral Staircase` brush has no effect. The type depends on the `/v` block.
{% endhint %}
