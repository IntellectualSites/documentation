---
description: Brushes for trees and other parts of the environment.
---

# Environment brushes
## The Tree Brush
**/b t [treetype]**: The tree brush plants a tree onto the block  clicked. The block must be able to support Minecraft's in-game tree-growth mechanics, so it must not be covered. You can specify which  tree type you wish. The available tree types can be listed with **/b t list**.

The arrow plants the tree on top of the clicked block, the gunpowder at the position of the clicked block.

**Aliases:** `[tree, treesnipe, tree_snipe]`

**Permissions:** `voxelsniper.brush.treesnipe`

### VoxelTrees Brush

**/b gt [parameter] [value]**

Each parameter is set with its own command, e.g. `/b gt tt 2`. Use **/b gt info** to list them in game.

* **lt** - leaf type *[block]*
    * The leaf block you want on your tree, e.g. `oak_leaves` (default) or `spruce_leaves`.
* **wt** - wood type *[block]*
    * The log you want on your tree, e.g. `oak_log` (default) or `spruce_log`.
* **tt** - tree thickness *[whole number]*
    * This field will determine the thickness of the entire tree. It is the radius of the trunk around its center block, so "0" will create a 1x1 trunk, "1" (default) a 3x3 trunk, and "2" a 5x5 trunk without corners. Just keep playing with the values to find a thickness you like.
* **rf** - root float *[true or false]*
    * Will determine if roots "float" above the surface
* **sh** - starting height *[whole number]*
    * Determines the starting height of the tree. Using 5 will float the tree 5 metres above the ground.
* **rl** - root length *[whole number]*
    * How long the roots will get.
* **ts** - trunk slope chance *[1-100]*
    * This will alter the percentage of how often, and the degree a tree will slope out its trunk. Using a low number will make extremely straight trees while "100" will produce very willowy trees and split  apart and slope dramatically. Do not use "0", as it currently causes an error.
* **bl** - branch length *[whole number]*
    * Determines the length of the branches that are generated
* **minr** - minimum amount of roots *[whole number]*
* **maxr** - maximum amount of roots *[whole number]*
    * Generates a random amount of roots within the given interval.
* **minh** - minimum height *[whole number]*
* **maxh** - maximum height *[whole number]*
    * Sets the height of the tree based on the given interval
* **minl** - minimum leaf node size *[whole number]*
* **maxl** - maximum leaf node size *[whole number]*
    * Will determine the size of the leaf balls that will be generated.
* **/b gt default** - restore default parameters

A minimum cannot be higher than its maximum, so increase the maximum first. The default values can be changed in the [`config.yml`](./Configuration.md#brush-properties).

A complex brush with MANY settings that allow you to create a variety of tree species, from realistic to fantastical. Experimentation is a must.

**Aliases:** `[generatetree, generate_tree]`

**Permissions:** `voxelsniper.brush.generatetree`

## Clean Snow Brush

* **/b cls**: The Clean Snow brush removes floating snow tiles. The brush is set to non-true circles by default.
* **/b cls true|false**: Sets whether the brush uses true or false circles.

{% hint style="danger" %}
Do not use this brush. It currently mixes up the coordinates, so it removes blocks somewhere else in the world instead of the floating snow.
{% endhint %}

**Aliases:** `[cleansnow, clean_snow]`

**Permissions:** `voxelsniper.brush.cleansnow`

## Clone Stamp Brush

Let's clone a street lamp styled structure. 

**Aliases:** `[clonestamp, clone_stamp]`

**Permissions:** `voxelsniper.brush.clonestamp`

### Setting up an appropriate Clone Zone

**/b cs**: The Clone / Stamp Cylinder Brush copies a zone of  blocks in a cylindrical shape, allowing those copied blocks to be pasted elsewhere (hereafter referred to as the "clone zone"). The Clone zone is defined relative to a "key block" you will make your copy selection from.

**/b 4**: The brush size variable sets the radius from the center of the clone zone.

{% hint style="success" %}
In this example, we've set our clone zone's radius to 4 to include the 3 blocks of the street lamp's arm and the torch on the side.
{% endhint %}

**/vc** (or **/b cs c [n]**) sets the centroid of the cylinder relative to the key block. The value can be set to a negative integer, enabling the clone  zone to extend below the key block.

{% hint style="success" %}
Because the center block is difficult to click as a key block on this structure, we use "/vc -1" to include the base of the pole that resides below our key block, which will be the first wood block in the lamp's "pole". /vh sets the height, in blocks, of the clone zone.
{% endhint %}
{% hint style="success" %}
The height is counted from the centroid point, so make sure that your height setting takes this into account if you are using a negative centroid! 
{% endhint %}

**Make your clone zone selection final** by right-clicking the key block with the Gunpowder tool. VoxelSniper will report the number of copied blocks.

**Re-adjust your Centroid** to paste in at floor-level with the "/vc" command.

{% hint style="info" %}
Often, this is as simple as inverting the centroid value from the Clone Zone's. In this example, we will adjust from "/vc -1" to "/vc 1" before Stamping our clone.
{% endhint %}

### Stamp methods

**Stamp a new copy of your clone zone with the Arrow tool.** The Stamp Zone comes in three flavors:

* **/b cs d**: The Default Clone Stamp pastes in the clone zone exactly as it was at the original key block's location, including the air / empty blocks.
* **/b cs a**: No-Air Clone Stamp the Clone Zone in, but does not stamp in the air blocks from the clone zone. This will build your stamp into the surrounding landscape.
* **/b cs f**: Fill Stamp replaces ONLY the empty blocks in the stamp zone. All existing blocks in the stamp zone will remain untouched.

These modes can also be set with their full names: `/b cs default`, `/b cs no_air` and `/b cs fill`.

{% hint style="warning" %}
The Fill Stamp currently does not work. It places all blocks at the clicked block instead of their own position. Also, the chat message always shows "Fill", no matter which mode you select.
{% endhint %}

{% hint style="info" %}
The Fill Stamp is meant for using the clone stamp brush with clumps for terraforming.
{% endhint %}

## CopyPasta Brush
**/b cp**

This is a 2-point cuboid copy and paste brush for snipers, **with rotation!**

For safety reasons, Snipers are limited to copying a region smaller than 10,000 blocks, which will accommodate a 21x21x21 region. The limit can be changed with `block-limit` in the `config.yml`. Snipers may also toggle the pasting of air with **/b cp air** if they so desire. You can set the rotation with **/b cp [n]**, where n is 0, 90, 180 or 270 degrees clockwise. The axis of rotation should be the column of your first point selection, but that is still being tested. Functionality of this brush is as follows:

1. Select two corners with the arrow (remember which you clicked first).
2. Copy the region with the powder.
3. Paste as many times as you would like with the powder, the blocks will be pasted as if this new point was the first block you had clicked with the arrow.
4. You may switch rotation at any point without losing your block array, but you cannot change the axis of rotation.
5. You may reset the brush at any time in the process by clicking the arrow a third time.

**Aliases:** `[copypasta, copy_pasta]`

**Permissions:** `voxelsniper.brush.copypasta`
