---
description: Brushes that shape terrain and change biomes.
---

# Terrain Brushes

{% hint style="info" %}
Apart from the fill down brush, these brushes do not use performers. If only one action is described, the arrow and the gunpowder do the same.
{% endhint %}

See also the [erosion](./Commands.md#the-erosion-brush), [overlay](./Commands.md#the-overlay-topsoil-brush) and [blend](./Commands.md#blend-brushes) brushes.

## Biome Brush

**/b bio**: Sets the biome in a circle with the brush size as radius, from the bottom to the top of the world.

* **/b bio [biome]**: Selects the biome. The default is `minecraft:plains`.
* **/b bio list**: Lists all available biomes.

**Aliases:** `[biome]`

**Permissions:** `voxelsniper.brush.biome`

## Fill Down Brush

**/b fd**: Fills the space below the clicked block in a circle with the brush size as radius. Each column is filled downwards until it reaches a block, for example to put ground under a floating island. This brush uses [performers](./Commands.md#performer).

* **/b fd all**: Fills air and liquids (default).
* **/b fd some**: Only fills air.
* **/b fd e**: Toggles whether only columns with an existing block are filled. The brush then looks for the lowest block within `/vh` blocks above and below the clicked block, and starts filling underneath it.
* **/b fd y [n]**: Sets the lowest y-level that is filled. The default is 0, so set a negative value to fill below that.
* **/b fd true|false**: Uses either the true circle algorithm or the normal one.

**Aliases:** `[filldown, fill_down]`

**Permissions:** `voxelsniper.brush.filldown`

## Pull Brush

**/b pull**: Pulls the terrain up or pushes it down in a ball with the brush size as radius. The effect is strongest in the center. Set the height with **/vh [n]**. A positive number raises the terrain, a negative one lowers it.

The arrow only moves the surface blocks, while the gunpowder moves the whole columns.

* **/b pull [pinch] [bubble]**: Changes the shape of the slope. A higher *pinch* makes the hill more pointed, a higher *bubble* makes it rounder and wider. Decimal numbers are allowed, e.g. `/b pull 0.5 0`.

**Permissions:** `voxelsniper.brush.pull`

## Erode BlendBall Brush

**/b eb**: Combines the [erosion brush](./Commands.md#the-erosion-brush) with the [blend ball brush](./Commands.md#blend-brushes). The area is eroded first and blended afterwards.

* **/b eb [preset]**: Selects an erosion preset, e.g. `/b eb melt`.
* **/b eb e|E|f|F [n]**: Sets the erosion parameters, the same as for `/b e`.
* **/b eb water**: Toggles water exclusion, the same as for `/b bb`.

**Aliases:** `[erodeblend, erode_blend, erodeblendball, erode_blend_ball]`

**Permissions:** `voxelsniper.brush.erodeblend`

## Ocean Brush

**/b o**: Turns terrain into an ocean, in a square around the clicked block. The terrain is mirrored at the water level, so high terrain becomes deep water.

* **/b o wlevel [n]**: Sets the water level. The minimum is 12, the default is 63.
* **/b o cfloor true|false**: If `true`, covers the sea floor with your `/v` block. The default is `false`.

**Aliases:** `[ocean]`

**Permissions:** `voxelsniper.brush.ocean`

## Flat Ocean Brush

**/b fo**: Replaces **whole chunks** with a flat ocean. Everything up to the floor level becomes dirt, everything up to the water level becomes water, and everything above is removed. The arrow changes the clicked chunk, the gunpowder also changes the 8 chunks around it.

* **/b fo yo [n]**: Sets the water level. The default is 29.
* **/b fo yl [n]**: Sets the floor level. The default is 8.

**Aliases:** `[flatocean, flat_ocean]`

**Permissions:** `voxelsniper.brush.flatocean`

## Canyon Brush

**/b ca**: Moves the terrain of the **whole chunk** you click down. Everything from y=63 upwards is moved to the selected y-level, and the space above is cleared. The arrow only changes the clicked chunk.

* **/b ca y [n]**: Sets the y-level the terrain is moved to, from -54 (default) to 60.

**Aliases:** `[canyon]`

**Permissions:** `voxelsniper.brush.canyon`

{% hint style="danger" %}
Do not use the gunpowder. It is meant to also change the chunks around the clicked one, but depending on your coordinates it may change far more chunks, or none. Use the canyon selection brush for multiple chunks.
{% endhint %}

## Canyon Selection Brush

**/b cas**: Works like the canyon brush, but for multiple chunks. Click a block in the first chunk and one in the last chunk. All chunks between them are changed as soon as the second one is set.

* **/b cas y [n]**: Sets the y-level the terrain is moved to, from -54 (default) to 60.

**Aliases:** `[canyonselection, canyon_selection]`

**Permissions:** `voxelsniper.brush.canyonselection`

## Regenerate Chunk Brush

**/b rc**: Regenerates the **whole chunk** you click with the seed of the world. All builds in the chunk are lost.

* **/b rc [biome]**: Regenerates the chunk with this biome.
* **/b rc default**: Uses the biomes of the world generator again (default).
* **/b rc list**: Lists all available biomes.

**Aliases:** `[regeneratechunk, regenerate_chunk]`

**Permissions:** `voxelsniper.brush.regeneratechunk`. Up to version 3.2.5, `voxelsniper.brush.ellipsoid` is also needed to select the brush.

## Block Reset Brush

**/b br**: Resets all blocks in a cube to their default state, for example the direction of stairs or the growth of crops. Doors, trapdoors, fence gates, signs, chests, furnaces, and redstone components such as repeaters are not changed.

**Aliases:** `[blockreset, block_reset]`

**Permissions:** `voxelsniper.brush.blockreset`

## Block Reset Surface Brush

**/b brs**: Meant to work like the block reset brush, but only for blocks that touch air.

**Aliases:** `[blockresetsurface, block_reset_surface]`

**Permissions:** `voxelsniper.brush.blockresetsurface`

{% hint style="danger" %}
Do not use this brush. It currently places the blocks near the coordinates 0, 0, 0 of the world instead of at the clicked position.
{% endhint %}
