---
description: Modify where and how a brush or edit changes blocks.
---

# Transforms

## Introduction

A transformation can be applied to a brush or globally to modify where
and how blocks are changed. Transforms are only available in FAWE.

## Syntax

### Multiple transforms

Use a comma (`,`) to randomly use a transform from a list e.g.
`#offset[0][1][0],#pattern[stone]` (offset the block one up, OR change
it to stone)

To use multiple transforms for each block, put one inside the other, e.g.
`#offset[0][1][0][#pattern[stone]]` (offset the block one up AND change
it to stone)

### Arguments

Transform arguments should be inside square brackets e.g.
`#offset[0][1][0]`

## Setting a transform

### `//gtransform [transform]`
Perm: `worldedit.global-transform`, `worldedit.transform.global`  
Desc: Set the global transform

### `/transform [transform]`
Perm: `worldedit.brush.options.transform`, `worldedit.transform.brush`  
Desc: Set the brush transform

## Transform List

The last `[transform]` is optional, and is applied in addition.

### `#offset[x][y][z][transform]`

Offsets all changes  
Example: `#offset[0][1][0]`

### `#spread[x][y][z][transform]`

Offsets each change randomly, up to the given distance in each direction  
Example: `#spread[2][0][2]`  
Aliases: `#randomoffset`

### `#rotate[x][y][z][transform]`

Rotates all changes around the initial position, in degrees. A single number rotates around the y axis.  
Example: `#rotate[90]`

### `#scale[x][y][z][transform]`

Scales all changes. A single number is used for all axes.  
Example: `#scale[2]`

### `#pattern[pattern][transform]`

Always places a specific pattern  
Example: `#pattern[stone]`

### `#linear[transforms]`

Uses the transforms one after the other  
Example: `#linear[#offset[0][1][0],#offset[0][3][0]]`  
Aliases: `#l`

### `#linear3d[transforms]`

Picks a transform based on the x, y and z coordinate  
Aliases: `#l3d`
