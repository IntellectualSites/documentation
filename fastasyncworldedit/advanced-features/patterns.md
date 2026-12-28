---
description: Patterns that FAWE adds to decide which blocks are placed.
---

# Patterns

A pattern decides which blocks are placed, e.g. in `//set <pattern>` or `/material <pattern>`. The basics and the common patterns are documented by WorldEdit: [WorldEdit patterns](https://worldedit.enginehub.org/en/latest/usage/general/patterns/).

This page only covers what FAWE adds.

## Syntax

### Arguments

Arguments are put in square brackets, e.g. `#simplex[10][stone,dirt]`. An argument can be another pattern.

### Inventory

In addition to `hand` and `offhand`, you can use a slot of your inventory, e.g. `slot5`.

### NBT data

Put a `|` in front of the NBT data. The WorldEdit syntax without it, e.g. `chest{Lock:"a"}`, does not work in FAWE.  
Example: `chest[facing=east]|{Lock:"a"}`

### Short names

* The name of a color is the wool of that color, e.g. `red` for `red_wool`
* Numeric block IDs from before Minecraft 1.13 work too, e.g. `35:14`, unless [`allow-legacy`](../configuration/configuration.md) is disabled

## General patterns

### `#existing`

The block that is already there

### `#hotbar`

Random blocks from your hotbar

### `#biome[biome]`

Sets the biome instead of a block  
Example: `#biome[forest]`  
Aliases: `$forest`

### `#mask[mask][pattern][pattern]`

Uses the first pattern where the mask matches, and the second one everywhere else  
Example: `#mask[oak_planks][dirt][stone]`

### `#typeswap[input][output]`

Replaces a part of the block name and keeps the block states. The example turns spruce stairs into oak stairs.  
With the permission `fawe.pattern.typeswap.regex`, the input can be a regular expression.  
Example: `#typeswap[spruce][oak]`  
Aliases: `#ts`, `#swaptype`

### `#fullcopy[source][rotate=false][flip=false]`

Places a whole clipboard at each block. The source is `#copy` for your clipboard, a schematic, a folder or a link. With `rotate` and `flip`, each copy is rotated or flipped randomly.  
Example: `#fullcopy[#copy][true][false]`

### `#buffer[pattern]`

Changes each block only once while the pattern is in use. Use it with a brush if you don't want to apply it to the same spot twice.  
Example: `#buffer[stone,dirt]`

### `#buffer2d[pattern]`

Like `#buffer`, but only changes one block in each column

## Offset patterns

`#offset`, `#spread` and `#solidspread` also take a single number for all three directions, e.g. `#spread[#existing][2]`.

### `#offset[pattern][x][y][z]`

Takes the block of the pattern at an offset  
Example: `#offset[#existing][0][5][0]`

### `#spread[pattern][x][y][z]`

Takes the block of the pattern at a random offset, up to the given distance in each direction  
Example: `#spread[#existing][2][0][2]`  
Aliases: `#randomoffset`

### `#solidspread[pattern][x][y][z]`

Like `#spread`, but only if there is a solid block at the offset  
Example: `#solidspread[#existing][2][0][2]`

### `#surfacespread[pattern][distance]`

Like `#spread`, but only moves along the surface. The distance is the number of random steps.  
Example: `#surfacespread[#existing][5]`

### `#relative[pattern]`

Aligns the pattern to the first block of the edit, e.g. where you click with a brush  
Example: `#relative[#clipboard]`  
Aliases: `#~`, `#rel`, `#r`

### `#!x[pattern], #!y[pattern], #!z[pattern]`

Ignores the x, y or z coordinate, so the pattern does not change along this axis  
Example: `#!y[#linear3d[stone,dirt]]`  
Aliases: `#nx`, `#nox`. Replace the `x` with `y` or `z` for the other axes

## Distributing patterns

These take a list of patterns, separated by commas.

### `#linear[patterns]`

Uses the patterns one after the other  
Example: `#linear[stone,dirt]`  
Aliases: `#l`

### `#linear2d[patterns][xscale=1][zscale=1]`

Picks a pattern based on the x and z coordinate  
Example: `#linear2d[stone,dirt]`  
Aliases: `#l2d`

### `#linear3d[patterns][xscale=1][yscale=1][zscale=1]`

Picks a pattern based on the x, y and z coordinate  
Example: `#linear3d[stone,dirt]`  
Aliases: `#l3d`

### `#simplex[scale][patterns]`

Distributes the patterns with simplex noise. A larger scale makes larger spots.  
Example: `#simplex[10][stone,dirt]`

### `#perlin[scale][patterns]`

Like `#simplex`, with perlin noise

### `#rmf[scale][patterns]`

Like `#simplex`, with ridged multi-fractal noise

### `#voronoi[scale][patterns]`

Like `#simplex`, with voronoi noise

## Color patterns

The blocks are picked by the average color of their texture. Colors are given as red, green, blue and alpha, from 0 to 255. Use 255 for alpha, otherwise there may be no matching block.

Use `//gtexture` to restrict which blocks are used.

### `#color[r][g][b][a]`

The block that is closest to a color  
Example: `#color[156][100][0][255]`  
Aliases: `#colour`

### `#averagecolor[r][g][b][a]`

The average of the existing block and a color  
Aliases: `#averagecolour`

### `#saturate[r][g][b][a]`

Saturates the existing block with a color

### `#desaturate[percent]`

Desaturates the existing block  
Example: `#desaturate[90]`

### `#lighten, #darken`

A lighter or darker version of the existing block

### `#anglecolor[distance]`

A darker block based on the angle of the existing terrain  
Example: `#anglecolor[10]`  
Aliases: `#anglecolour`
