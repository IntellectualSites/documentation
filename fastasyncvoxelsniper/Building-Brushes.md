---
description: Brushes that help with building, such as the shell brushes.
---

# Building Brushes

{% hint style="info" %}
These brushes do not use performers. If only one action is described, the arrow and the gunpowder do the same.
{% endhint %}

## Shell Brushes

The shell brushes replace the inside of an object and keep its outer layer. All blocks that do not touch the `/vr` block are replaced with the `/v` block.

{% hint style="success" %}
To hollow out a stone ball, use `/b shb`, `/v air` and `/vr air`, and click the ball with a brush size that covers it. Only the blocks next to the air around it remain.
{% endhint %}

| Brush       | Usage    | Aliases                       | Permission                     | Area                                                        |
|-------------|----------|-------------------------------|--------------------------------|-------------------------------------------------------------|
| Shell Ball  | `/b shb` | `shellball`, `shell_ball`     | `voxelsniper.brush.shellball`  | A ball                                                      |
| Shell Voxel | `/b shv` | `shellvoxel`, `shell_voxel`   | `voxelsniper.brush.shellvoxel` | A cube                                                      |
| Shell Set   | `/b shs` | `shellset`, `shell_set`       | `voxelsniper.brush.shellset`   | A cuboid. Click two opposite corners to select it.          |

The arrow uses the clicked block as center or corner, the gunpowder the block in front of it.

The selection of the shell set brush is limited to 5,000,000 blocks. This can be changed with `max-size` in the [`config.yml`](./Configuration.md#brush-properties).

## Spiral Staircase Brush

**/b sstair**: Creates a square spiral staircase. The arrow builds it downwards from the clicked block, the gunpowder upwards from the block in front of it. The space inside the staircase is cleared.

* **/b [size]**: Sets the distance from the center to the outside.
* **/vh [n]**: Sets the height.
* **/v [block]**: Sets the block. Full blocks, slabs and stairs are supported. It must be a single block and not a pattern.
* **/b sstair c|cc**: Turns the staircase clockwise (`c`, default) or counterclockwise (`cc`).
* **/b sstair n|e|s|w**: Sets the side the staircase opens to. The default is `n`.

**Aliases:** `[spiralstaircase, spiral_staircase]`

**Permissions:** `voxelsniper.brush.spiralstaircase`

## Rotation 2D Brush

**/b rot2 [angle]**: Rotates the blocks around the clicked block horizontally, by an angle from 0 to 360 degrees. The brush size is the radius of the rotated area. Angles that are not a multiple of 90 can slightly change the shape.

**Aliases:** `[rot2d, rotation2d, rotation_2d]`

**Permissions:** `voxelsniper.brush.rot2d`

## Rotation 2D Vertical and Rotation 3D Brush

{% hint style="danger" %}
Do not use these brushes. They currently read and remove the wrong blocks, and do not rotate the area correctly.
{% endhint %}

* **/b rot2v [angle]**: Meant to rotate the blocks vertically around the x-axis. Aliases: `[rot2dv, rotation2dvert, rotation_2d_vert]`. Permission: `voxelsniper.brush.rot2dvert`
* **/b rot3 p|r|y [angle]**: Meant to rotate the blocks with a separate pitch (`p`), roll (`r`) and yaw (`y`) angle. Aliases: `[rot3d, rotation3d, rotation_3d]`. Permission: `voxelsniper.brush.rot3d`

## Set Redstone Rotate Brush

**/b setrr**: Increases the delay of all repeaters in a cuboid by one step. Repeaters with the highest delay start again with the lowest. Click two opposite corners to select the cuboid.

**Aliases:** `[set_redstone_rotate]`

**Permissions:** `voxelsniper.brush.setredstonerotate`

{% hint style="info" %}
Despite its name, this brush does not change the direction of the repeaters.
{% endhint %}

## Set Redstone Flip Brush

**/b setrf**: Meant to flip the direction of all repeaters in a cuboid. Click two opposite corners to select the cuboid.

* **/b setrf ns**: Flips repeaters that face north or south (default). Aliases: `[n, s]`
* **/b setrf ew**: Flips repeaters that face east or west. Aliases: `[e, w]`

**Aliases:** `[setredstoneflip, set_redstone_flip]`

**Permissions:** `voxelsniper.brush.setredstoneflip`

{% hint style="warning" %}
This brush currently changes the delay of the repeaters instead of their direction. `ns` swaps a delay of 1 and 3, and `ew` does not work.
{% endhint %}

## Scanner Brush

**/b sc**: Searches for the `/v` block in a straight line behind the face you click, and tells you if it was found. This can be used to find ores or hidden rooms. No blocks are changed.

* **/b sc d [n]**: Sets how many blocks deep the brush searches, from 1 to 64. The default is 24.

**Aliases:** `[scanner]`

**Permissions:** `voxelsniper.brush.scanner`
