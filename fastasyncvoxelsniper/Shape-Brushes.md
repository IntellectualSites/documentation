---
description: Brushes that place blocks in a specific shape.
---

# Shape Brushes

These brushes place blocks in a specific shape. Unless noted otherwise, they use the [performer](./Commands.md#performer) set with `/p`, the block set with `/v`, and the brush size set with `/b [size]`.

Unless noted otherwise, the arrow uses the block you click as the center, and the gunpowder uses the block in front of the clicked face.

Brushes with a `true|false` parameter use a slightly rounder "true" circle or sphere if set to `true`. The default is `false`.

## Basic Shapes

| Brush      | Usage                     | Aliases  | Permission                 | Shape                                                           |
|------------|---------------------------|----------|----------------------------|-----------------------------------------------------------------|
| Snipe      | `/b s`                    | `snipe`  | `voxelsniper.brush.snipe`  | A single block. The brush size is ignored.                      |
| Ball       | `/b b [true\|false]`      | `ball`   | `voxelsniper.brush.ball`   | A ball.                                                         |
| Voxel      | `/b v`                    | `voxel`  | `voxelsniper.brush.voxel`  | A cube. The arrow and the gunpowder both use the clicked block. |
| Disc       | `/b d [true\|false]`      | `disc`   | `voxelsniper.brush.disc`   | A flat, horizontal disc.                                        |

## Voxel Disc Brush

**/b vd**: Creates a flat, horizontal square.

**Aliases:** `[voxeldisc, voxel_disc]`

**Permissions:** `voxelsniper.brush.voxel_disc` to select the brush and `voxelsniper.brush.voxeldisc` to use it

## Disc Face Brush

**/b df**: Creates a disc that is aligned with the face you click. Clicking the side of a block creates a vertical disc, clicking the top or bottom a horizontal one.

* **/b df true|false**: Uses either the true circle algorithm or the normal one.

**Aliases:** `[discface, disc_face]`

**Permissions:** `voxelsniper.brush.discface`

## Voxel Disc Face Brush

**/b vdf**: Creates a square that is aligned with the face you click.

**Aliases:** `[voxeldiscface, voxel_disc_face]`

**Permissions:** `voxelsniper.brush.voxel_disc` to select the brush and `voxelsniper.brush.voxeldiscface` to use it

## Checker Voxel Disc Brush

**/b cvd**: Creates a flat, horizontal square with a checkerboard pattern. Only every second block is changed.

* **/b cvd true|false**: If `true` (default), the pattern is aligned with the world coordinates, so that several snipes fit together. If `false`, the pattern is aligned with the clicked block.

**Aliases:** `[checkervoxeldisc, checker_voxel_disc]`

**Permissions:** `voxelsniper.brush.checkervoxeldisc`

## Cylinder Brush

**/b c**: Creates a vertical cylinder.

* **/b c h [n]**: Sets the height, the same as `/vh [n]`. The cylinder reaches `n` blocks above its lowest layer. The default is 1.
* **/b c c [n]**: Moves the lowest layer up (positive number) or down (negative number), the same as `/vc [n]`. The default is 0.
* **/b c true|false**: Uses either the true circle algorithm or the normal one.

**Aliases:** `[cylinder]`

**Permissions:** `voxelsniper.brush.cylinder`

## Ring Brush

**/b ri**: Creates a flat, horizontal ring. The brush size is the outer radius.

* **/b ri ir [n]**: Sets the inner radius. The default is 0, which creates a full disc.
* **/b ri true|false**: Uses either the true circle algorithm or the normal one.

**Aliases:** `[ring]`

**Permissions:** `voxelsniper.brush.ring`

## Ellipse Brush

**/b el**: Creates a flat ellipse. Clicking the top or bottom of a block creates a horizontal ellipse, clicking a side a vertical one. The brush size is ignored.

* **/b el x [n]**: Sets the first radius, from 1 to 9999. The default is 10.
* **/b el y [n]**: Sets the second radius, from 1 to 9999. The default is 10.
* **/b el t [n]**: Sets the number of steps used to draw the outline, from 1 to 2000. The default is 200. Increase it if a large ellipse has gaps.
* **/b el fill**: Toggles whether the ellipse is filled. By default, only the outline is created.

**Aliases:** `[ellipse]`

**Permissions:** `voxelsniper.brush.ellipse`

## Ellipsoid Brush

**/b elo**: Creates a filled ellipsoid. The brush size is ignored, so set the three radii first. They are 0 by default.

* **/b elo x [n]**: Sets the radius on the x-axis.
* **/b elo y [n]**: Sets the radius on the y-axis.
* **/b elo z [n]**: Sets the radius on the z-axis.
* **/b elo true|false**: Adds half a block to each radius for a rounder shape. The default is `false`.

**Aliases:** `[ellipsoid]`

**Permissions:** `voxelsniper.brush.ellipsoid`

## Dome Brush

**/b do**: Creates a hollow dome. The brush size is the radius and `/vh [n]` the height. Use a negative height for a dome that points downwards. The height must not be 0.

This brush does not use performers. It always places the `/v` block.

**Aliases:** `[dome]`

**Permissions:** `voxelsniper.brush.dome`

## Line Brush

**/b l**: Creates a straight line. Set the first point with the arrow, then click the second point with the gunpowder. The first point is kept, so you can draw several lines from it.

**Aliases:** `[line]`

**Permissions:** `voxelsniper.brush.line`

## Jagged Line Brush

**/b j**: Creates a scattered, uneven line. Set the first point with the arrow, then click the second point with the gunpowder.

* **/b j r [n]**: Sets how many blocks are placed for each block of the line, from 1 to 10. The default is 3.
* **/b j s [n]**: Sets how far the blocks can be away from the line. Use at least 1. The default is 3.

**Aliases:** `[jagged, jaggedline, jagged_line]`

**Permissions:** `voxelsniper.brush.jaggedline`

## Spline Brush

**/b sp**: Creates a curve from two endpoints and two control points. The control points define in which direction the curve bends.

1. Use **/b sp ss** and click both endpoints with the gunpowder.
2. Use **/b sp sc** and click both control points with the gunpowder.
3. Use **/b sp ren** to create the curve.

* **/b sp ss**: Toggles the endpoint selection mode.
* **/b sp sc**: Toggles the control point selection mode. Clicking a control point with the arrow removes it.
* **/b sp ren**: Creates the curve.
* **/b sp clear**: Clears all points. Use this to change an endpoint.

**Aliases:** `[spline]`

**Permissions:** `voxelsniper.brush.spline`. Up to version 3.2.5, `voxelsniper.brush.ellipsoid` is also needed to select the brush.

## Triangle Brush

**/b tri**: Creates a filled triangle at any angle. Select the three corners with the arrow, then click with the gunpowder to create the triangle.

**Aliases:** `[triangle]`

**Permissions:** `voxelsniper.brush.triangle`

## Set Brush

**/b set**: Fills a cuboid. Click two opposite corners, and the area between them is changed as soon as the second one is set. The arrow selects the clicked block, the gunpowder the block in front of it.

The selection is limited to 5,000,000 blocks. This can be changed with `selection-size-max` in the [`config.yml`](./Configuration.md#brush-properties).

**Permissions:** `voxelsniper.brush.set`

## Blob Brush

**/b blob**: Creates a randomly shaped blob within the brush size. The arrow grows a blob from the center outwards. The gunpowder starts with a full ball and randomly removes blocks from the outside.

* **/b blob g [n]**: Sets the growth percentage from 1 to 9999, where 100 is 1%. The default is 1000. A higher value creates larger blobs with the arrow, and smaller ones with the gunpowder.

**Aliases:** `[splatblob]`

**Permissions:** `voxelsniper.brush.blob`

## Splatter Brushes

These brushes create random splatters within a shape. First, blocks are randomly placed as seeds, which then grow with each recursion.

| Brush               | Usage    | Aliases                                  | Permission                            | Shape                     |
|---------------------|----------|------------------------------------------|---------------------------------------|---------------------------|
| Splatter Ball       | `/b sb`  | `splatterball`, `splatter_ball`          | `voxelsniper.brush.splatterball`      | A ball                    |
| Splatter Disc       | `/b sd`  | `splatterdisc`, `splatter_disc`          | `voxelsniper.brush.splatterdisc`      | A flat, horizontal disc   |
| Splatter Voxel      | `/b sv`  | `splattervoxel`, `splatter_voxel`        | `voxelsniper.brush.splattervoxel`     | A cube                    |
| Splatter Voxel Disc | `/b svd` | `splattervoxeldisc`, `splatter_voxel_disc` | `voxelsniper.brush.splattervoxeldisc` and `voxelsniper.brush.splattervoxel` | A flat, horizontal square |

The splatter voxel disc brush needs both permissions: `voxelsniper.brush.splattervoxel` to select the brush and `voxelsniper.brush.splattervoxeldisc` to use it.

They all have the same parameters, e.g. `/b sb s 500`:

* **s [n]**: Seed percentage from 1 to 9999, where 100 is 1%. The default is 1000.
* **g [n]**: Growth percentage from 1 to 9999, where 100 is 1%. The default is 1000.
* **r [n]**: Recursions from 1 to 10. The default is 3.

See also the [Splatter Overlay Brush](./Commands.md#splatter-overlay-brush).
