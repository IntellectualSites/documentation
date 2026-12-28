---
description: Drain or fix liquids, and add or melt snow.
---

# Nature Commands

## Drain

This command removes water from a spherical region (picture 1).

-   You must choose a location which contains water to execute this
    command. This command will drain water from a sphere around you with
    the defined `radius` with the center being your current position.

-   Note that the command only deletes the water in one pool: if you
    have another pool inside your radius, it will be ignored (picture
    2).

-   With the argument `-w` you can change the water-logged [block
    state](https://minecraft.wiki/w/Block_states) of blocks
    to "false". For example, wooden slabs will be "dried" and no longer
    be water-logged (picture 3).

-   With the argument `-p` all plants which are in the water will be
    removed (picture 4).

The middle of the selection in the images below is marked by a yellow
block.

### Usage

`//drain <radius> [-w] [-p]`

### Permission

`worldedit.drain`

### Visual Examples

1.  ![drain.png](https://i.imgur.com/wnjgiXJ.png)

2.  ![drain\_resource.png](https://i.imgur.com/YTGLAqx.png)

3.  ![drain-w.png](https://i.imgur.com/mf5arBW.png)

4.  ![drain-p.png](https://i.imgur.com/r1NAWsr.png)

## Fixwater

This command helps to generate a water sea around you. Additionally, you
can fix an existing sea (picture 1).

-   You must choose a location which contains water to execute this
    command. This command will replace air with water from a half sphere
    around you with the defined `radius` with the center being your
    current position (picture 2).

-   Similar to `//drain` this command will only execute for blocks in
    the same water pool or hole: if you have another water pool or hole
    inside your radius, it will be ignored (picture 3).

The middle of the selection in the images below is marked by a yellow
block.

### Usage

`//fixwater <radius>`

### Permission

`worldedit.fixwater`

### Visual Examples

1.  ![fixwater.png](https://i.imgur.com/eaFTnG0.png)

2.  ![fixwater-full.png](https://i.imgur.com/Krav8oA.png)

3.  ![fixwater\_resource.png](https://i.imgur.com/FBuYNm4.png)

## Fixlava

This command helps to generate a lava sea around you. Additionally, you
can fix an existing sea (picture 1).

-   You must choose a location which contains lava to execute this
    command. This command will replace air with lava from a half sphere
    around you with the defined `radius` with the center being your
    current position (picture 2).

-   Similar to `//drain` this command will only execute for blocks in
    the same lava pool or hole: if you have another lava pool or hole
    inside your radius, it will be ignored (picture 3).

The middle of the selection in the images below is marked by a yellow
block.

### Usage

`//fixlava <radius>`

### Permission

`worldedit.fixlava`

### Visual Examples

1.  ![fixlava.png](https://i.imgur.com/wbA3QsB.png)

2.  ![fixlava-full.png](https://i.imgur.com/0zhsjLL.png)

3.  ![fixlava\_resource.png](https://i.imgur.com/zmaFyy7.png)

## Snow

With this command, you generate snow around you (picture 1).

-   The command will execute for a circle with the defined `radius`
    around you.

-   The snow will only be generated above the highest block in the X- & Z
    coordinate, so your Y-coordinate does not matter, and it’s easy to
    change a hilly or mountain region.

-   The command will generate snow only above a free solid block. So
    this command doesn’t remove grass plants.

The middle of the selection in the images below is marked by a yellow
block.

### Usage

`//snow [radius]`

### Permission

`worldedit.snow`

### Visual Examples

1.  ![snow.png](https://i.imgur.com/vsXCLVH.png)

## Thaw

With this command, you melt snow around you (picture 1).

-   The command will execute for a circle with the defined `radius`
    around you.

-   The snow will only be removed above the highest block in the X- & Z
    coordinate, so your Y-coordinate does not matter, and it’s easy to
    change a hilly or mountain region.

The middle of the selection in the images below is marked by a yellow
block.

### Usage

`//thaw [radius]`

### Permission

`worldedit.thaw`

### Visual Examples

1.  ![thaw.png](https://i.imgur.com/Z5f3djS.png)
