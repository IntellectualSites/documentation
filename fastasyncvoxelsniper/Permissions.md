---
description: Permissions for the tools, commands and brushes of FastAsyncVoxelSniper.
---

# Permissions

Without a permission plugin, only operators have these permissions.

## General

| Permission                      | Description                                                                                                      |
|---------------------------------|------------------------------------------------------------------------------------------------------------------|
| `voxelsniper.sniper`            | Use the tools and all [commands](./Commands.md) that are not listed below. Each brush needs its own permission as well. |
| `voxelsniper.goto`              | Use [`/goto`](./Commands.md#goto)                                                                                |
| `voxelsniper.ignorelimitations` | Ignore the maximum brush size and the restricted blocks set in the [`config.yml`](./Configuration.md)             |
| `voxelsniper.admin`             | Use `/vs reload` and `/vs debugpaste`, and get notified about updates                                            |

## Brushes

| Brush | Command | Permission |
|-------|---------|------------|
| [Ball](./Shape-Brushes.md#basic-shapes) | `/b b` | `voxelsniper.brush.ball` |
| [Biome](./Terrain-Brushes.md#biome-brush) | `/b bio` | `voxelsniper.brush.biome` |
| [Blend Ball](./Commands.md#blend-brushes) | `/b bb` | `voxelsniper.brush.blendball` |
| [Blend Disc](./Commands.md#blend-brushes) | `/b bd` | `voxelsniper.brush.blenddisc` |
| [Blend Voxel](./Commands.md#blend-brushes) | `/b bv` | `voxelsniper.brush.blendvoxel` |
| [Blend Voxel Disc](./Commands.md#blend-brushes) | `/b bvd` | `voxelsniper.brush.blendvoxeldisc` |
| [Blob](./Shape-Brushes.md#blob-brush) | `/b blob` | `voxelsniper.brush.blob` |
| [Block Reset](./Terrain-Brushes.md#block-reset-brush) | `/b br` | `voxelsniper.brush.blockreset` |
| [Block Reset Surface](./Terrain-Brushes.md#block-reset-surface-brush) | `/b brs` | `voxelsniper.brush.blockresetsurface` |
| [Canyon](./Terrain-Brushes.md#canyon-brush) | `/b ca` | `voxelsniper.brush.canyon` |
| [Canyon Selection](./Terrain-Brushes.md#canyon-selection-brush) | `/b cas` | `voxelsniper.brush.canyonselection` |
| [Checker Voxel Disc](./Shape-Brushes.md#checker-voxel-disc-brush) | `/b cvd` | `voxelsniper.brush.checkervoxeldisc` |
| [Clean Snow](./Environment-brushes.md#clean-snow-brush) | `/b cls` | `voxelsniper.brush.cleansnow` |
| [Clone Stamp](./Environment-brushes.md#clone-stamp-brush) | `/b cs` | `voxelsniper.brush.clonestamp` |
| [Comet](./Entity-Brushes.md#the-meteor-brush) | `/b meteor` | `voxelsniper.brush.comet` |
| [Copy Pasta](./Environment-brushes.md#copypasta-brush) | `/b cp` | `voxelsniper.brush.copypasta` |
| [Cylinder](./Shape-Brushes.md#cylinder-brush) | `/b c` | `voxelsniper.brush.cylinder` |
| [Disc](./Shape-Brushes.md#basic-shapes) | `/b d` | `voxelsniper.brush.disc` |
| [Disc Face](./Shape-Brushes.md#disc-face-brush) | `/b df` | `voxelsniper.brush.discface` |
| [Dome](./Shape-Brushes.md#dome-brush) | `/b do` | `voxelsniper.brush.dome` |
| [Drain](./Commands.md#the-drain-brush) | `/b drain` | `voxelsniper.brush.drain` |
| [Ellipse](./Shape-Brushes.md#ellipse-brush) | `/b el` | `voxelsniper.brush.ellipse` |
| [Ellipsoid](./Shape-Brushes.md#ellipsoid-brush) | `/b elo` | `voxelsniper.brush.ellipsoid` |
| [Entity](./Entity-Brushes.md#the-entity-brush) | `/b en` | `voxelsniper.brush.entity` |
| [Entity Removal](./Entity-Brushes.md#entity-removal-brush) | `/b er` | `voxelsniper.brush.entityremoval` |
| [Eraser](./Tool-brushes.md#eraser-brush) | `/b erase` | `voxelsniper.brush.eraser` |
| [Erode](./Commands.md#the-erosion-brush) | `/b e` | `voxelsniper.brush.erode` |
| [Erode BlendBall](./Terrain-Brushes.md#erode-blendball-brush) | `/b eb` | `voxelsniper.brush.erodeblend` |
| [Extrude](./Entity-Brushes.md#extrude-brush) | `/b ex` | `voxelsniper.brush.extrude` |
| [Fill Down](./Terrain-Brushes.md#fill-down-brush) | `/b fd` | `voxelsniper.brush.filldown` |
| [Flat Ocean](./Terrain-Brushes.md#flat-ocean-brush) | `/b fo` | `voxelsniper.brush.flatocean` |
| [Generate Tree](./Environment-brushes.md#voxeltrees-brush) | `/b gt` | `voxelsniper.brush.generatetree` |
| [Heat Ray](./Entity-Brushes.md#the-heat-ray) | `/b hr` | `voxelsniper.brush.heatray` |
| [Jagged Line](./Shape-Brushes.md#jagged-line-brush) | `/b j` | `voxelsniper.brush.jaggedline` |
| [Jockey](./Entity-Brushes.md#the-jockey-brush) | `/b jockey` | `voxelsniper.brush.jockey` |
| [Lightning](./Entity-Brushes.md#the-lightning-brush) | `/b light` | `voxelsniper.brush.lightning` |
| [Line](./Shape-Brushes.md#line-brush) | `/b l` | `voxelsniper.brush.line` |
| [Move](./Entity-Brushes.md#move-brush) | `/b mv` | `voxelsniper.brush.move` |
| [Ocean](./Terrain-Brushes.md#ocean-brush) | `/b o` | `voxelsniper.brush.ocean` |
| [Overlay](./Commands.md#the-overlay-topsoil-brush) | `/b over` | `voxelsniper.brush.overlay` |
| [Painting](./Tool-brushes.md#the-painting-picker-brush) | `/b paint` | `voxelsniper.brush.painting` |
| [Pull](./Terrain-Brushes.md#pull-brush) | `/b pull` | `voxelsniper.brush.pull` |
| [Punish](./Entity-Brushes.md#punish-brush) | `/b p` | `voxelsniper.brush.punish` |
| [Random Erode](./Commands.md#the-random-erode-brush) | `/b re` | `voxelsniper.brush.randomerode` |
| [Regenerate Chunk](./Terrain-Brushes.md#regenerate-chunk-brush) | `/b rc` | `voxelsniper.brush.regeneratechunk` |
| [Ring](./Shape-Brushes.md#ring-brush) | `/b ri` | `voxelsniper.brush.ring` |
| [Rotation 2D](./Building-Brushes.md#rotation-2d-brush) | `/b rot2` | `voxelsniper.brush.rot2d` |
| [Rotation 2D Vertical](./Building-Brushes.md#rotation-2d-vertical-and-rotation-3d-brush) | `/b rot2v` | `voxelsniper.brush.rot2dvert` |
| [Rotation 3D](./Building-Brushes.md#rotation-2d-vertical-and-rotation-3d-brush) | `/b rot3` | `voxelsniper.brush.rot3d` |
| [Ruler](./Tool-brushes.md#the-ruler-brush) | `/b r` | `voxelsniper.brush.ruler` |
| [Scanner](./Building-Brushes.md#scanner-brush) | `/b sc` | `voxelsniper.brush.scanner` |
| [Set](./Shape-Brushes.md#set-brush) | `/b set` | `voxelsniper.brush.set` |
| [Set Redstone Flip](./Building-Brushes.md#set-redstone-flip-brush) | `/b setrf` | `voxelsniper.brush.setredstoneflip` |
| [Set Redstone Rotate](./Building-Brushes.md#set-redstone-rotate-brush) | `/b setrr` | `voxelsniper.brush.setredstonerotate` |
| [Shell Ball](./Building-Brushes.md#shell-brushes) | `/b shb` | `voxelsniper.brush.shellball` |
| [Shell Set](./Building-Brushes.md#shell-brushes) | `/b shs` | `voxelsniper.brush.shellset` |
| [Shell Voxel](./Building-Brushes.md#shell-brushes) | `/b shv` | `voxelsniper.brush.shellvoxel` |
| [Sign Overwrite](./Entity-Brushes.md#sign-overwrite-brush) | `/b sio` | `voxelsniper.brush.signoverwrite` |
| [Snipe](./Shape-Brushes.md#basic-shapes) | `/b s` | `voxelsniper.brush.snipe` |
| [Snow Cone](./Entity-Brushes.md#snow-cone-brush) | `/b snow` | `voxelsniper.brush.snowcone` |
| [Spiral Staircase](./Building-Brushes.md#spiral-staircase-brush) | `/b sstair` | `voxelsniper.brush.spiralstaircase` |
| [Splatter Ball](./Shape-Brushes.md#splatter-brushes) | `/b sb` | `voxelsniper.brush.splatterball` |
| [Splatter Disc](./Shape-Brushes.md#splatter-brushes) | `/b sd` | `voxelsniper.brush.splatterdisc` |
| [Splatter Overlay](./Commands.md#splatter-overlay-brush) | `/b sover` | `voxelsniper.brush.splatteroverlay` |
| [Splatter Voxel](./Shape-Brushes.md#splatter-brushes) | `/b sv` | `voxelsniper.brush.splattervoxel` |
| [Splatter Voxel Disc](./Shape-Brushes.md#splatter-brushes) | `/b svd` | `voxelsniper.brush.splattervoxeldisc` and `voxelsniper.brush.splattervoxel` |
| [Spline](./Shape-Brushes.md#spline-brush) | `/b sp` | `voxelsniper.brush.spline` |
| [Stencil](./Stencil-Brush.md#stencil-brush) | `/b st` | `voxelsniper.brush.stencil` |
| [Stencil List](./Stencil-Brush.md#stencillist-brush) | `/b sl` | `voxelsniper.brush.stencillist` |
| [Three Point Circle](./Entity-Brushes.md#three-point-circle-brush) | `/b tpc` | `voxelsniper.brush.threepointcircle` |
| [Tree Snipe](./Environment-brushes.md#the-tree-brush) | `/b t` | `voxelsniper.brush.treesnipe` |
| [Triangle](./Shape-Brushes.md#triangle-brush) | `/b tri` | `voxelsniper.brush.triangle` |
| [Underlay](./Commands.md#underlay-brush) | `/b under` | `voxelsniper.brush.underlay` |
| [Voltmeter](./Tool-brushes.md#the-volt-meter-brush) | `/b volt` | `voxelsniper.brush.voltmeter` |
| [Voxel](./Shape-Brushes.md#basic-shapes) | `/b v` | `voxelsniper.brush.voxel` |
| [Voxel Disc](./Shape-Brushes.md#voxel-disc-brush) | `/b vd` | `voxelsniper.brush.voxeldisc` and `voxelsniper.brush.voxel_disc` |
| [Voxel Disc Face](./Shape-Brushes.md#voxel-disc-face-brush) | `/b vdf` | `voxelsniper.brush.voxeldiscface` and `voxelsniper.brush.voxel_disc` |
| [Warp](./Entity-Brushes.md#the-warp-in-style-brush) | `/b warp` | `voxelsniper.brush.warp` |

{% hint style="info" %}
For brushes with two permissions, the first one is needed to use the brush, and the second one to select it. Without both, the brush does not work.

Up to version 3.2.5, the Regenerate Chunk and Spline brushes also need `voxelsniper.brush.ellipsoid` to select them.
{% endhint %}
