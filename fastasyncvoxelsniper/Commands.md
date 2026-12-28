---
description: Commands, performers and common brushes of FastAsyncVoxelSniper.
---

# VoxelSniper Commands

## VoxelSniper Default Commands

---
### Reset your Vox

This command is to reset your brush settings

![img.png](images/Commands/brushReset.png)

**Usage:** `/d`

**Aliases:** `[default]`

**Permissions:** `voxelsniper.sniper`

{% hint style="info" %}
When you are new to VoxelSniper, be in the habit of using this after every job, especially if you are doing heavy terraforming where one click can cause a big mess to clean up.
{% endhint %}

---

### VoxelSniper Settings

This command will give you a printout of all of VoxelSniper's current settings, letting you check them over before you pull the trigger.

![img.png](images/Commands/vs.png)

**Usage:** `/vs`

**Aliases:** `[voxel_sniper, voxelsniper, favs, fastasyncvoxelsniper]`

**Permissions:** `voxelsniper.sniper`

{% hint style="info" %}
Replace and ink information is only displayed on applicable brushes. If you're not seeing them, make sure you are using the proper brush! `/vs brushes`: This command returns all of VoxelSniper's brush options.
{% endhint %}

---

### **vs brusheslong**

Brush long-name List. This command will give you the long-name versions of the brushes.

![img.png](images/Commands/brushesLong.png)

**Usage:** `/vs brusheslong`

**Aliases:** `[voxelsniper brusheslong, fastasyncvoxelsniper brusheslong]`

**Permissions:** `voxelsniper.sniper`

---

### **vs brushes**

Brush short-name List. This command will give you the short-name versions of the brushes.

![img.png](images/Commands/brushesAbbreviated.png)

**Usage:** `/vs brushes`

**Aliases:** `[voxelsniper brushes, fastasyncvoxelsniper brushes]`

**Permissions:** `voxelsniper.sniper`

---

### **vs perf**

Performer List. This command returns all of VoxelSniper's Performer options in short names.

![img.png](images/Commands/perfAbbreviated.png)

**Usage:** `/vs perf`

**Aliases:** `[vs performer]`

**Permissions:** `voxelsniper.sniper`

---

### **vs perflong**

Performer long-name List. This command will give you the long-name versions of the performers.

![img.png](images/Commands/perfLong.png)

**Usage:** `/vs perflong`

**Aliases:** `[vs performerlong]`

**Permissions:** `voxelsniper.sniper`

### Other `/vs` commands

* `/vs range [range]`: Limits the distance in blocks at which you can snipe. Leave out the range to go back to the default, which is the view distance of the server.
* `/vs enable`, `/vs disable`, `/vs toggle`: Turns sniping on or off for you.
* `/vs info`: Shows the plugin version and links.
* `/vs reload`: Reloads the configuration. Requires `voxelsniper.admin`.
* `/vs debugpaste`: Uploads debug information. Requires `voxelsniper.admin`.

---

## Brush

---

### **/b [instructions]**

The brush command is the gateway to the VoxelSniper box of world-editing wonders. This command can be as simple  as changing the active brush type, its size, or changing the settings of a brush (such as those of the Erosion Brush). Many brushes behave wildly differently depending on the settings you've loaded into your Sniper's Brush, so make sure you know what variables you are working with before pulling the trigger!

![img.png](images/Commands/brush.png)

**Usage:**

* `/b <size>`: Sets the brush size, from 0 to 500.
* `/b <brush> [instructions]`: Selects a brush or changes its settings. See [here](./Permissions.md#brushes) for a list of all brushes.
* `/b`: Switches back to the previous brush.

**Aliases:** `[brush]`

**Permissions:** `voxelsniper.sniper`

{% hint style="info" %}
Each brush also has its own permission, e.g. `voxelsniper.brush.ball`. Without the permission `voxelsniper.ignorelimitations`, the brush size is limited to `litesniper-max-brush-size` in the `config.yml` (default: 7), and the blocks listed in `litesniper-restricted-materials` cannot be used.
{% endhint %}

{% hint style="info" %}
Most brushes have their own in-game manual! To access this, we just ask VoxelSniper for "info" on that particular brush
{% endhint %}

{% hint style="success" %}
`/b b info` - will give you information on the Ball Brush.
{% endhint %}

---

## Performer

A performer defines how a brush places blocks. First select a brush, then its performer with `/p <performer>`. The default performer is `m` (material).

**Usage:** `/p <performer>`, or `/p` to show the current settings

**Aliases:** `[performer, perf]`

**Permissions:** `voxelsniper.sniper`

The blocks for the performer are set with these commands. If you leave out the block, the block you are looking at is used:

* `/v [pattern]`: The block or [FAWE pattern](https://intellectualsites.gitbook.io/fastasyncworldedit/advanced-features/patterns) to place. Only single blocks, random patterns (`50%stone,50%dirt`), random states (`*oak_log`), block categories (`##wool`), type or state changes (`^oak_stairs`) and the clipboard (`#clipboard`) are supported. Aliases: `[voxel, vi, voxelink, voxel_ink]`
* `/vr [block]`: The block to replace. Aliases: `[voxelreplace, voxel_replace, vir, voxelinkreplace, voxel_ink_replace]`
* `/vl <blocks>`: Adds blocks to the voxel list. Put a `-` in front of a block to remove it. `/vl clear` clears the list. Aliases: `[voxellist, voxel_list]`

You can also set `/v` and `/vr` by [crouching and clicking a block](./Getting-Started.md#select-blocks-by-clicking).

![img.png](images/Commands/performerExample.png)

The first letter stands for what is placed, the second one for what is replaced:

* `m` (material): When replacing, only the block type has to match, e.g. all `oak_stairs`.
* `i` (ink) and `c` (combo): When replacing, the whole block state has to match, e.g. `oak_stairs[facing=north]`.
* `x` and `n` in front of a letter: Only replaces blocks that are not (`x`, exclude) or that are (`n`, include) in the voxel list.
* `p` at the end: The "no physics" variant of a performer.

Examples:

* To place a ball of dirt, use `/b b`, `/p m` and `/v dirt`.
* To replace a ball of stone with a ball of dirt, use `/b b`, `/p mm`, `/v dirt` and `/vr stone`.
* To turn stairs that face north without changing other stairs, use `/b b`, `/p ii`, `/v oak_stairs[facing=east]` and `/vr oak_stairs[facing=north]`.
* To replace everything except stone, use `/b b`, `/p xm`, `/v dirt` and `/vl stone`.

### All Performers

| Performer | Aliases                   | Without physics                | Replaces                                             |
|-----------|---------------------------|--------------------------------|------------------------------------------------------|
| `m`       | `mat`, `material`         | `mp`, `mat-nophys`             | All blocks, except those that already have the type of the `/v` block |
| `i`       | `ink`                     | `ip`, `ink-nophys`             | All blocks                                           |
| `c`       | `combo`                   | `cp`, `combo-nophys`           | All blocks                                           |
| `mm`      | `mat-mat`                 | `mmp`, `mat-mat-nophys`        | Blocks with the same type as `/vr`                   |
| `im`      | `ink-mat`                 | `imp`, `ink-mat-nophys`        | Blocks with the same type as `/vr`                   |
| `cm`      | `combo-mat`               | `cmp`, `combo-mat-nophys`      | Blocks with the same type as `/vr`                   |
| `mi`      | `mat-ink`                 | `mip`, `mat-ink-nophys`        | Blocks with the same block state as `/vr`            |
| `ii`      | `ink-ink`                 | `iip`, `ink-ink-nophys`        | Blocks with the same block state as `/vr`            |
| `ci`      | `combo-ink`               | `cip`, `combo-ink-nophys`      | Blocks with the same block state as `/vr`            |
| `mc`      | `mat-combo`               | `mcp`, `mat-combo-nophys`      | Blocks with the same block state as `/vr`            |
| `ic`      | `ink-combo`               | `icp`, `ink-combo-nophys`      | Blocks with the same block state as `/vr`            |
| `cc`      | `combo-combo`             | `ccp`, `combo-combo-nophys`    | Blocks with the same block state as `/vr`            |
| `xm`      | `exclude-mat`             | -                              | Blocks that are not in the voxel list                |
| `xi`      | `exclude-ink`             | -                              | Blocks that are not in the voxel list                |
| `xc`      | `exclude-combo`           | -                              | Blocks that are not in the voxel list                |
| `nm`      | `include-mat`             | -                              | Blocks that are in the voxel list                    |
| `ni`      | `include-ink`             | -                              | Blocks that are in the voxel list                    |
| `nc`      | `include-combo`           | -                              | Blocks that are in the voxel list                    |

You can also list all performers in game with `/vs perf`.

{% hint style="info" %}
All performers place the whole block state of the `/v` block, so performers with the same description in this table currently do the same. The "no physics" variants currently do not differ from the normal ones either.

The voxel list always compares the whole block state. For example, `oak_stairs` in the list does not match stairs that face another direction than the default one.
{% endhint %}

{% hint style="info" %}
Some brushes, such as the erosion brush, do not use performers as it would not augment their functionality.
{% endhint %}

---

## Height and Center

Some brushes also use a height and a center:

* `/vh [n]`: Sets the height, e.g. for the [cylinder brush](./Shape-Brushes.md#cylinder-brush). Aliases: `[voxel_height, voxelheight]`
* `/vc [n]`: Sets the center, e.g. for the [cylinder brush](./Shape-Brushes.md#cylinder-brush). Aliases: `[voxel_center, voxelcenter]`

**Permissions:** `voxelsniper.sniper`

---

## Toolkits

By default, the arrow and gunpowder are your only tools. With toolkits, you can use other items as well. Each toolkit has its own brush, brush size, blocks and other settings, so you can switch between brushes by changing the item in your hand.

**Usage:**

* `/btool assign <arrow|gunpowder> <toolkit>`: Assigns the item in your hand to a toolkit, either as its arrow or as its gunpowder. The toolkit is created if it does not exist yet.
* `/btool remove`: Removes the item in your hand from its toolkit.
* `/btool remove <toolkit>`: Removes a toolkit.

**Aliases:** `[brush_toolkit, brushtoolkit]`

**Permissions:** `voxelsniper.sniper`

{% hint style="success" %}
Hold a stick and use `/btool assign arrow trees`, then hold a blaze rod and use `/btool assign gunpowder trees`. While you hold one of them, commands such as `/b t` and `/b 5` only change the toolkit `trees`. The arrow and gunpowder keep their own settings.
{% endhint %}

{% hint style="info" %}
The toolkit `default` contains the arrow and gunpowder and cannot be changed or removed. Toolkits are lost when the server restarts, and also when you leave if `persist-sessions-on-logout` is disabled in the [`config.yml`](./Configuration.md).
{% endhint %}

---

## Goto

Teleports you to the highest block at these coordinates in your current world.

**Usage:** `/goto <x> <z>`

**Permissions:** `voxelsniper.goto`

---

## The Erosion Brush

The erosion brush removes blocks with many exposed faces and fills up blocks with many covered faces.

**Usage:** `/b e [preset]`

**Aliases:** `[erode]`

**Permissions:** `voxelsniper.brush.erode`

Each parameter is set with its own command. The parameters are case-sensitive:

* `/b e e [n]`: Erosion faces. Blocks with at least this many exposed faces are removed.
* `/b e E [n]`: Erosion recursions. How often the erosion is repeated.
* `/b e f [n]`: Fill faces. Empty blocks with at least this many covered faces are filled.
* `/b e F [n]`: Fill recursions. How often the filling is repeated.

The presets set all four parameters at once:

| Preset        | Erosion faces (`e`) | Erosion recursions (`E`) | Fill faces (`f`) | Fill recursions (`F`) |
|---------------|---------------------|--------------------------|------------------|-----------------------|
| `default`     | 0                   | 1                        | 0                | 1                     |
| `melt`        | 2                   | 1                        | 5                | 1                     |
| `fill`        | 5                   | 1                        | 2                | 1                     |
| `smooth`      | 3                   | 1                        | 3                | 1                     |
| `lift`        | 6                   | 0                        | 1                | 1                     |
| `float_clean` | 6                   | 1                        | 6                | 1                     |

The arrow uses the parameters as they are set. The gunpowder swaps the erosion and fill parameters.

{% hint style="info" %}
Always start small with recursions, and work your way up if needed! Re-sniping in a different location with a weaker brush can yield a better result than using a stronger brush in fewer locations!
{% endhint %}

The brush size is set separately with `/b [size]`, e.g. `/b 10`.

{% hint style="info" %}
The ideal sizes for erosion brushes tended to run between 8-20. Larger brushes are far more clumsy and often yield unwanted results.
{% endhint %}

### Example: The "melt" preset

`/b e melt` does the same as these commands:

* `/b e e 2` - Our brush will be eroding blocks with 2 or more exposed faces. This means that only blocks that are well-embedded within the landscape will be kept, giving us that "wither" to the landscape we want.
* `/b e f 5` - New blocks will only be created if what has been eroded has created a block space with 5 or more covered faces. This is just to keep things a bit smoother as we melt our landscape away.
* `/b e E 1` - This is our brush strength parameter for erosion. The melt brush repeats its erode function in the assigned area once.
* `/b e F 1` - This is our brush strength parameter for filling. The melt brush repeats its fill function in the assigned area once.

{% hint style="info" %}
Note how powerful the melt brush is with just *one* recursion!
{% endhint %}

---

## The Random-Erode Brush
The downside to the normal erosion brush is that, with repeated usage, an area can become too perfectly smooth. The landscape,  for example, can look more like melted wax than dirt and stone. This  randomized variant produces similar results without generating these  inorganic features.
On each click, the four erosion parameters are randomized. This brush is also easier to use, as it uses the regular brush size variable. 

Usage: `/b re`

**Aliases:** `[random_erode, randomerode]`

**Permissions:** `voxelsniper.brush.randomerode`

{% hint style="info" %}
The **arrow tool** variant of the brush favors erosion while the **gunpowder tool** version favors fill.
{% endhint %}

**Example with arrow:**

![img.png](images/Commands/randomErodeArrow.png)

**Example with gunpowder:**

![img.png](images/Commands/randomErodeGunpowder.png)

---

## The Overlay / Topsoil Brush

The overlay brush paints over existing landscape.

![img.png](images/Commands/bOverlay.png)

Usage: `/b over d [n]`, where `n` is the depth in blocks

The Overlay Brush will "spray-paint" the top  most blocks in its area to the blocktype set by your "/v" command (see [Performer](#performer)). This can be used to easily clean up any exposed materials once you are done  with the erosion brush, or to create new fill material to link two pieces of landscape together.

Usage: `/b over info`

![img.png](images/Commands/overlayInfo.png)

**Aliases:** `[overlay]`

**Permissions:** `voxelsniper.brush.overlay`

{% hint style="info" %}
By default, this brush will only paint over "natural" materials (stone, dirt, gravel, grass, sand, sandstone, clay, etc). Trees are not included, and ores only for the gunpowder.
{% endhint %}

The area covered by the Overlay Brush is defined by the brush size variable.
When using this brush, the arrow tool will "spray down" onto the topmost blocks of the spray zone and replace them. The gunpowder places the blocks on top of the surface instead. The default depth is 3.

**/b over all** will set the brush to paint over all material types.
You can return to "natural" mode with **/b over some**.

{% hint style="success" %}
**/b over d 5 + /v sand + /b 20 + /b over all** will be a substantial "desert maker" brush that will demolish any structures in its wake using the arrow tool.
{% endhint %}

---

## Splatter Overlay Brush

This brush combines the functions of the Splatter and Overlay Brushes.

![img.png](images/Commands/splatterOverlay.png)

Usage: `/b sover`

* `/b sover s [n]`: Seed percentage from 1 to 9999, where 100 is 1%. The default is 1000.
* `/b sover g [n]`: Growth percentage from 1 to 9999, where 100 is 1%. The default is 1000.
* `/b sover r [n]`: Recursions from 1 to 10. The default is 3.
* `/b sover d [n]`: Depth in blocks. The default is 3.
* `/b sover yoff [n]`: Offset on the y-axis.
* `/b sover randh`: Toggles a random height.
* `/b sover all|some`: Overlays all blocks, or only natural ones.

**Aliases:** `[splatter_overlay, splatteroverlay]`

**Permissions:** `voxelsniper.brush.splatteroverlay`

{% hint style="info" %}
What you see through `/b sover info`:
{% endhint %}

![img.png](images/Commands/splatterOverlayInfo.png)

The `/v` Voxel Select value is used to paint in, as an overlay brush would, using the seed (s), growth (g) and recursion (r) of the splatter. The arrow replaces the surface, the gunpowder places the blocks on top of it.

---

## Underlay Brush
The Underlay is essentially the opposite of the Overlay Brush and will paint the ceilings of caves and buildings by your **/v** command. The `d` parameter determines the depth of the brush. This will be how high you want the brush to penetrate.

![img.png](images/Commands/underlayInfo.png)

Usage: `/b under d [n]`

`/b under all` affects all blocks, `/b under some` only natural ones (default). The default depth is 3.

{% hint style="warning" %}
Use the arrow for this brush. The gunpowder currently does nothing.
{% endhint %}

**Aliases:** `[underlay]`

**Permissions:** `voxelsniper.brush.underlay`

---

## Blend Brushes

This suite of brushes allows the sniper to clean up ragged borders  between different types of materials. 
The brush looks at the neighboring blocks of each block in the brush's area of effect to determine which  material is the most common neighbor. 
If the brush can find a most common neighboring material for a given voxel (this excludes ties), 
that voxel is changed to better match the surrounding blocks.

The user may choose to either include or exclude air in this search:

By using the **arrow tool**, air is included, so repeated uses of these brushes are likely to act similarly to the melt and smooth presets of the erosion brush. 

On the other hand, excluding air (by using the **gunpowder tool**) will make repeated uses of the blend brushes act more like the fill preset of the erosion brush. 

Additionally, water may also be optionally included or excluded (default). 

Blend brushes use standard brush size and several available shapes:

![img.png](images/Commands/blendBall.png)

**Usage:**
* `/b bd`: Blend Disc
* `/b bb`: Blend Ball
* `/b bvd`: Blend Voxel Disc
* `/b bv`: Blend Voxel
* `/b <brush> water`: Toggles water exclusion, e.g. `/b bb water`

**Aliases:** `[blenddisc, blend_disc]`, `[blendball, blend_ball]`, `[blendvoxeldisc, blend_voxel_disc]`, `[blendvoxel, blend_voxel]`

**Permissions:** `voxelsniper.brush.blenddisc`, `voxelsniper.brush.blendball`, `voxelsniper.brush.blendvoxeldisc`, `voxelsniper.brush.blendvoxel`

---

## The Drain Brush

The drain brush removes all liquid (water or lava) in a ball shape using the standard brush size variable.

![img.png](images/Commands/drain.png)

Usage: `/b drain`

* `/b drain d`: Toggles the shape of the brush to be a disc.
* `/b drain true|false`: Uses either the true sphere algorithm or the normal one.

**Aliases:** `[dr]`

**Permissions:** `voxelsniper.brush.drain`
