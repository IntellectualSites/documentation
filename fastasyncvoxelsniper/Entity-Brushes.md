---
description: Brushes that spawn, remove or affect entities.
---

# Entity Brushes

{% hint style="info" %}
Apart from the three-point circle brush, these brushes do not use performers.
{% endhint %}

## The Entity Brush
**/b en [EntityType]**: The Entity Brush allows a user to snipe-spawn single or groups (defined by the brush size variable) of  entities from a safe distance.

{% hint style="success" %}
After entering "/b en sheep" and "/b 5", clicking the sniper will spawn 5 sheep at the snipe-point.
{% endhint %}

{% hint style="info" %}
You must have the animal or monster you wish to spawn enabled in Bukkit to be able to create it with VoxelSniper.
{% endhint %}

**/b en list**: Shows a full list of available entities. The default is `zombie`.

**Aliases:** `[entity]`

**Permissions:** `voxelsniper.brush.entity`

## Entity Removal Brush

**/b er**: Removes all entities in the chunks around the target block. The brush size is measured in blocks and rounded to whole chunks. By default, players, NPCs, item frames and paintings are not removed.

* **/b er add [entity class]**: Adds an exemption.
* **/b er remove [entity class]**: Removes an exemption.
* **/b er list**: Lists all available entity classes.

**Aliases:** `[entityremoval, entity_removal]`

**Permissions:** `voxelsniper.brush.entityremoval`

## The Heat Ray

**/b hr**: The Heat Ray Brush burns nearby blocks and cinders  others to a "burned" state by altering them to materials like  cobblestone, or obsidian. Try torching a village with it! The Heat Ray  Brush uses the brush size variable to widen or narrow its beam.

* **/b hr true|false**: Uses soul fire instead of normal fire.
* **/b hr oct [n]**: Octaves parameter for the noise generator.
* **/b hr amp [n]**: Amplitude parameter for the noise generator.
* **/b hr freq [n]**: Frequency parameter for the noise generator.

**Aliases:** `[heatray, heat_ray]`

**Permissions:** `voxelsniper.brush.heatray`

## The Lightning Brush
**/b light**: Lightning will strike the block sniped.

**Aliases:** `[lightning]`

**Permissions:** `voxelsniper.brush.lightning`

## The Meteor Brush
**/b meteor**: A fireball is launched towards the block sniped.

* **/b meteor balls big|small**: Sets the size of the fireball. The default is small.
* **/b meteor true|false**: The same, where `true` is big and `false` is small.

This brush is called "Comet" in game.

**Aliases:** `[comet, com, met]`

**Permissions:** `voxelsniper.brush.comet`

{% hint style="warning" %}
Cannot be undone! Also, anti-grief plugins that block explosions may nerf this brush.
{% endhint %}

## The Warp-in-Style Brush

**/b warp**: This brush will warp you to the block sniped using the  arrow. The gunpowder will warp you too, and create a lightning bolt at the sniped block as well: Amaze and astound your friends!

**Aliases:** `[world]`

**Permissions:** `voxelsniper.brush.warp`

## The Jockey Brush

**/b jockey**: This brush allows you to sit on any other player or creature. Ride a slime, or just annoy the holy hell out of someone you wish would log off. Crotch + Face = FUN!

* **/b jockey [player-only] [inverse] [stack]** - Sets the mode with three `true|false` values:
    * *player-only* - If `true`, only other players can be used as a target.
    * *inverse* - If `true`, your target sits on you.
    * *stack* - If `true`, stacks the entities around you on top of you, within twice the brush size. This has no effect if *inverse* is `true`.

* **/b jockey t [mode]** - Sets the mode by its name:

| Mode                  | Same as                         |
|-----------------------|---------------------------------|
| `normal_all_entities` | `/b jockey false false false` (default) |
| `normal_player_only`  | `/b jockey true false false`    |
| `invert_all_entities` | `/b jockey false true false`    |
| `invert_player_only`  | `/b jockey true true false`     |
| `stack_all_entities`  | `/b jockey false false true`    |
| `stack_player_only`   | `/b jockey true false true`     |

Except for the stack modes, the arrow uses the entity closest to you in the chunk of the clicked block and the 8 chunks around it.

The gunpowder ejects the passenger again.

**Permissions:** `voxelsniper.brush.jockey`

## Three-Point Circle Brush

**/b tpc accurate|default|smooth** - Use the arrow brush to select three points, which form the corners of a triangle. Use the powder brush to have VoxelSniper place the circle that circumscribes that  triangle. Works at ANY angle, although some angles work better than  others.
* **accurate|default|smooth** - Toggles how picky this brush is about placing blocks.
    * *accurate* - Only those blocks which are as close to mathematically perfect as possible.
    * *default* - A balanced mode which is generally pretty accurate, but can still leave gaps at some odd angles.
    * *smooth* - The brush will place every block that could reasonably be expected to be part of the circle. Tends to make the discs thicker. May still miss a few blocks in some worst-case scenarios, but will get most of just about any circle.
* **/b tpc list** - Lists these modes.

**Aliases:** `[threepointcircle, three_point_circle]`

**Permissions:** `voxelsniper.brush.threepointcircle`

## Move Brush
The Move Brush will move a selection by a specified amount of blocks. (Max 5000000 blocks) Set the amounts first, then select one corner with the arrow and the other one with the gunpowder. The selection is moved as soon as both are set.

* **/b mv x [n]** - Sets the amount for the x-axis. (positive number => east)
* **/b mv y [n]** - Sets the amount for the y-axis. (positive number => up)
* **/b mv z [n]** - Sets the amount for the z-axis. (positive number => south)
* **/b mv reset** - Resets the amount and direction to 0

The limit can be changed with `max-block-count` in the [`config.yml`](./Configuration.md#brush-properties).

**Aliases:** `[move]`

**Permissions:** `voxelsniper.brush.move`

## Punish Brush

The punish brush will apply a specific punishment to all living entities in the brush size radius, except yourself. Use **/b p toggleSelf** to include yourself.

**/b p [punishment]**

You can list all available punishments by typing: **/b p list**.

Some punishments accept an additional potion level parameter. This will basically define how "intensive" the effect is. This is specified with **/vc [level]**, where 0 (default) is the first potion level. You can also define the length in seconds with **/vh [duration]**. The default is 1 second.

| Punishment        | Effect                                                                                                   |
|-------------------|----------------------------------------------------------------------------------------------------------|
| `fire`            | Sets the entities on fire. This is the default.                                                          |
| `lightning`       | Strikes the entities with lightning.                                                                     |
| `kill`            | Kills the entities.                                                                                      |
| `randomtp`        | Teleports the entities up to 200 blocks away on the x-axis and z-axis, at the same height.               |
| `force`           | Pushes the entities away from the clicked block. Set the strength with `/vc`, it has no effect at 0.     |
| `hypno`           | Shows players your `/v` block instead of the real blocks, up to `/vc` blocks around them. No blocks are changed. |
| `all_potion`      | Blindness, nausea, slowness and jump boost                                                               |
| `blindness`       | Blindness                                                                                                |
| `drunk`           | Nausea                                                                                                   |
| `slow`            | Slowness                                                                                                 |
| `jump`            | Jump boost                                                                                               |
| `absorption`      | Absorption                                                                                               |
| `damage_resistance` | Resistance                                                                                             |
| `fast_digging`    | Haste                                                                                                    |
| `fire_resistance` | Fire resistance                                                                                          |
| `heal`            | Instant health                                                                                           |
| `health_boost`    | Health boost                                                                                             |
| `hunger`          | Hunger                                                                                                   |
| `increase_damage` | Meant to give strength, but currently does not work                                                      |
| `invisibility`    | Invisibility                                                                                             |
| `night_vision`    | Night vision                                                                                             |
| `poison`          | Poison                                                                                                   |
| `regeneration`    | Regeneration                                                                                             |
| `saturation`      | Saturation                                                                                               |
| `slow_digging`    | Mining fatigue                                                                                           |
| `speed`           | Speed                                                                                                    |
| `water_breathing` | Water breathing                                                                                          |
| `weakness`        | Weakness                                                                                                 |
| `wither`          | Wither                                                                                                   |

* **/b p toggleSelf**: Toggles whether you are punished as well.
* **/b p toggleHypnoLandscape**: Toggles whether `hypno` only replaces existing blocks. By default, it replaces air as well.
* **/b p toggleSM [player]**: Meant to only punish this player.

{% hint style="warning" %}
`/b p toggleSM` currently has no effect. All entities within the brush size are still punished.
{% endhint %}

The arrow applies the punishment. The gunpowder extinguishes all living entities within the brush size, and removes blindness, nausea, slowness and jump boost from them.

**Aliases:** `[punish]`

**Permissions:** `voxelsniper.brush.punish`

## Sign Overwrite Brush

The sign overwrite brush overwrites the text of signs. **/b sio**

The arrow sets one/multiple sign/signs. The powder tool will read the text of the targeted sign into the internal buffer.

Available parameters:

* **/b sio [1-4] set [text]** - Sets the text of a line in the internal buffer. (e.g. /b sio 1 set This is text.) Color codes with `&` are supported. The maximum length of a line is 15 characters.
* **/b sio [1-4] toggle** - Enables or disables a line. Disabled lines are not changed.
* **/b sio clear** - Clears the internal buffer. (Alias: c)
* **/b sio clearall** - Clears the internal buffer and enables all lines again. (Alias: ca)
* **/b sio side front|back** - Sets the side of the sign.
* **/b sio list** - Lists the available sides.
* **/b sio multiple true|false** - Enables or disables the ranged mode. With ranged mode enabled, all signs in a box (with x=z=2*brushSize+1 and y=2*voxelHeight+1) will be set. (Alias: m)
* **/b sio save [name]** - Saves the buffer to a file. (Alias: s)
* **/b sio open [name]** - Loads the buffer from a file. (Alias: o)

The files are saved as `plugins/FastAsyncVoxelSniper/signs/[name].vsign`.

**Aliases:** `[signoverwrite, sign_overwrite]`

**Permissions:** `voxelsniper.brush.signoverwrite`

## Extrude Brush

* **/b ex**: The extrude brush will pull or push blocks in a cylinder shape, using a disk-face as a base. The height it copies to is based on your /vh [height], the radius of the disk-face base is  based on /b # and the blocks that are extruded are based on your /vl  settings. Clicking with the arrow will "push" inwards, clicking with the gunpowder will "pull" outwards, relative to the face clicked.
* **/b ex true**: Uses a true disk for extruding.
* **/b ex false**: Turns off the true disk (default).
* **/vl [blocks]**: Determines which blocks get extruded. The whole block state has to match.

{% hint style="info" %}
`/b ex`, `/vh 5`, `/b 10`, `/vl stone oak_planks`, *click with gunpowder*: This would extrude all stone and oak plank blocks in a 10 block disk radius outward, relative to the face clicked.
{% endhint %}

{% hint style="warning" %}
This brush currently only works if you click the top, south or east face of a block. Nothing happens on the other faces.
{% endhint %}

**Aliases:** `[extrude]`

**Permissions:** `voxelsniper.brush.extrude`

## Snow cone brush
**/b snow**: Great for making snowy mountain tops. This brush only works with the gunpowder and you need to click snow, or a block with air above it, for it to generate. Click again to let it grow. The brush size is ignored.

{% hint style="warning" %}
This brush currently leaves gaps in the snow around the clicked block when it grows over empty ground.
{% endhint %}

**Aliases:** `[snowcone, snow_cone]`

**Permissions:** `voxelsniper.brush.snowcone`
