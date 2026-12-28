---
description: Save an area as a stencil and paste it with a brush.
---

# Stencil Brush

Stencil works similarly to schematics, you select an area, save it and later load it and paste it. By default, the max size of a saved stencil is 50,000 blocks. It can be changed with `default-max-save-volume` in the `config.yml`.

* **/b st info**: Shows in-game help.
* **/b st [fill|full|replace] [name]**: Selects the paste method for stencil and the stencil to be pasted. If no paste method is given, it defaults to fill. To make a new stencil, type /b st [name] and select a cuboid with first two arrow right clicks, third arrow right click will select paste point. Right click with gunpowder to paste.
    * *fill: Paste only into air blocks.*
    * *full: Paste all blocks, including air.*
    * *replace: Paste everything except air, and replace existing blocks.*

The stencils are saved as `plugins/FastAsyncVoxelSniper/stencils/[name].vstencil`. If you select three points while an existing stencil is loaded, it is overwritten.

{% hint style="warning" %}
The `replace` method currently places blocks in the wrong position, unless the paste point of the stencil is at its lowest x and z coordinates. This also affects the StencilList brush if the stencil is not rotated.
{% endhint %}

**Aliases:** `[stencil]`

**Permissions:** `voxelsniper.brush.stencil`

## StencilList Brush

StencilList brush takes existing stencils and pastes them in a random order. This can be useful, for example, for pasting a set of trees. To create a StencilList, navigate to **plugins/FastAsyncVoxelSniper/stencilLists/** and create a .txt file, the name of this file is the same as your stencilList name. The contents of the file is each stencil name on its own line, without the `.vstencil` ending.

To load a stencilList, you type **/b sl [fill|full|replace] [name]**. Now when you right-click with your arrow, it pastes randomly one of the stencils defined in the file. The gunpowder does the same, but also rotates the stencil randomly by 0, 90, 180 or 270 degrees.

* **/b sl info**: Shows in-game help.

**Aliases:** `[stencillist, stencil_list]`

**Permissions:** `voxelsniper.brush.stencillist`
