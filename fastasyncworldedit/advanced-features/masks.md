---
description: Masks that FAWE adds to restrict which blocks an edit changes.
---

# Masks

A mask restricts which blocks are changed by an edit. The basics and the common masks are documented by WorldEdit: [WorldEdit masks](https://worldedit.enginehub.org/en/latest/usage/general/masks/).

This page only covers what FAWE adds.

{% hint style="info" %}
The masks `#fullcube`, `#exposed` and `#clipboard` of the latest WorldEdit version are not available in FAWE.
{% endhint %}

## Syntax

### Multiple masks

Use `,` to match blocks that match any of the masks, and `&` to match blocks that match all of them. In WorldEdit, `,` only works for blocks, and a space is used instead of `&`.

Example: `grass_block,$[desert]` matches all grass blocks, and all blocks in a desert.

{% hint style="warning" %}
If you combine masks, put what follows `!`, `$`, `%`, `<` and `>` in square brackets. With `grass_block,$desert`, only `$desert` would be used.
{% endhint %}

### Arguments

Arguments are put in square brackets, e.g. `#offset[0][5][3][stone]`. An argument can be another mask.

### Block names

You can use a [regular expression](https://en.wikipedia.org/wiki/Regular_expression) to match several blocks, e.g. `.*_log` for all blocks ending with `_log`.

## Source masks

WorldEdit's `//gmask` and `/mask` are destination masks: they check the blocks that are already in the world. FAWE also has source masks, which check the blocks that are about to be placed, e.g. the blocks in your clipboard.

* `//gsmask [mask]` applies to all your edits
* `/smask [mask]` applies to the brush you are holding

Run them without a mask to remove the current one.

Example: `//gsmask !water` pastes your clipboard without its water.

## Mask list

### `#offset[x][y][z][mask]`

Tests the mask at an offset from the block  
Example: `#offset[0][-2][0][stone]`

### `{[min][max]`

Restricts blocks to a radius range around the first block of the edit  
Example: `{[0][10]`

### `~[mask][min=1][max=8]`

Blocks with a specific number of neighbors that match the mask. WorldEdit only checks if there is at least one.  
Example: `~[water][2][4]`

### `|[mask][min=1][max=8]`

Like `~`, but only counts the four neighbors to the sides  
Example: `|[air][1][2]`  
Aliases: `#beside`

### `#wall`

Blocks that have air next to them on one of the four sides

### `/[min][max]`

Restricts to terrain with a specific slope. Use a `d` for degrees, otherwise the values are the number of blocks the terrain rises per block.  
Add `[-o]` to only match blocks that are exposed at the surface.  
Example: `/[0d][45d]`  
Aliases: `#angle`, `\`

### `#surfaceangle[min][max][size=1]`

Restricts to surfaces that face in a specific angle, in degrees. `0` is a flat floor, `90` is a wall. The size is the radius that is used to calculate the angle.  
Example: `#surfaceangle[0][30]`

### `#roc[min][max]`

Restricts to a specific rate of change of the slope. Takes the same arguments as `/`.  
Example: `#roc[0d][45d]`

### `#extrema[min][max]`

Restricts to terrain extrema, such as peaks and valleys. Takes the same arguments as `/`.  
Example: `#extrema[0d][45d]`

### `#simplex[scale][min][max]`

Uses simplex noise as the mask. `min` and `max` are between 0 and 100.  
Example: `#simplex[10][0][50]`

### `#xaxis, #yaxis, #zaxis`

Restricts to the x, y or z axis of the first block of the edit

### `#air`

Air blocks

### `#liquid`

Liquid blocks

### `#hotbar`

The blocks in your hotbar

### `#true, #false`

Matches always or never
