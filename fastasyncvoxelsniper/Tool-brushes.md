---
description: Utility brushes, such as the ruler.
---

# Tool brushes

{% hint style="info" %}
These brushes do not use Performers
{% endhint %}

## The Ruler Brush

**/b r**: The Ruler Brush allows a sniper to use a snipe with the  Arrow and a snipe with Gunpowder to define two points. VS will then  print measurements in the change in X, Y and Z, along with a Euclidean  distance.

* **/b r [x] [y] [z]**: Instead of measuring, the arrow places your `/v` block at this offset from the clicked block.
* **/b r ruler**: Switches back to measuring.

**Aliases:** `[ruler]`

**Permissions:** `voxelsniper.brush.ruler`

## The Painting Picker Brush

**/b paint**: The Painting Picker Brush allows a sniper to use the Arrow and Gunpowder to cycle through available painting styles until the desired painting is reached.

{% hint style="info" %}
You must be within arm's length of the painting to use your tools in this fashion.
{% endhint %}
{% hint style="info" %}
You can also target a painting within arm's reach and use **/paint** for the next painting, **/paint back** for the previous one, or **/paint [art]** for a specific one, e.g. `/paint kebab`. This requires the permission `voxelsniper.sniper`.
{% endhint %}

**Aliases:** `[painting]`

**Permissions:** `voxelsniper.brush.painting`

## The Volt-Meter Brush

**/b volt**: The Volt-Meter Brush allows a sniper to use the Arrow and Gunpowder to get redstone power distance/information

* Right-click with your arrow to see whether the block and each of its six faces are powered.
* Right-click with your gunpowder to get the power level of a redstone wire. The power level drops by one with each block, so it tells you how many blocks remain before the line will require a repeater.

**Aliases:** `[voltmeter]`

**Permissions:** `voxelsniper.brush.voltmeter`

## Load Chunk Tool

**/vchunk**

Meant to refresh the chunk you are standing in, for example if it is not displayed correctly.

**Aliases:** `[voxelchunk, voxel_chunk]`

**Permissions:** `voxelsniper.sniper`

{% hint style="warning" %}
This command currently refreshes the wrong chunk, unless you are standing next to the coordinates 0, 0. Rejoin the server instead.
{% endhint %}

## Eraser Brush

**/b erase**

Ever want to kill a build but didn't want to have to fix the land afterwards? The eraser brush deletes all blocks except sand, stone,  dirt, grass, sandstone and gravel. The landscape remains more or less  intact! If you want to ignore water as well, simply use the powder brush instead of the arrow brush. The brush affects a cube with the brush size as radius.

**Aliases:** `[eraser]`

**Permissions:** `voxelsniper.brush.eraser`
