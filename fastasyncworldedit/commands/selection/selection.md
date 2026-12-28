---
description: Create, resize and change selections.
---

# Selection Commands

## Sel

Some FAWE commands require a region selection to designate what will be modified. This command allows you to amend or remove your current selection.

**Usage:** `//sel [-d] [selector]`

- Without any arguments you deselect your current region selection.
- The `selector` argument is used to change the selection shape (= selection type).
- With `-d` you change your default selection type.

**Aliases:** `[ deselect, desel, /; ]`

**Permission:** `worldedit.analysis.sel`

### Selection-Types

#### Cuboid

This is the most commonly used selection and the **default type**. The cuboid selection requires two points to be defined.

![Selection Type 1](images/sel-cuboid.png)

#### Extend

This is an advanced version of the cuboid selection. After the first two points are defined, the selection can be 
expanded by defining even more points. The final selection will remain a cuboid.

![Selection Type 2](images/sel-extend.png)

#### Poly

With this type you get a geometrical selection with a free polygonal border. The height of the polygon is determined 
by the Y-coordinate of the highest and lowest positions. An infinite amount of points can be defined. The border 
connects all corners and is sorted by an incrementing number.

![Selection Type 2](images/sel-poly.png)

#### Ellipsoid

In this selection, your region is an ellipsoid. The `position 1` argument defines the mid-point, the `position 2` 
argument is used to alter the length, width and height of the ellipsoid.

![Selection Type 2](images/sel-ellipsoid.png)

#### Sphere

This selection yields a spherical region. The `position 1` argument defines the mid-point and the `position 2` argument 
defines the radius.

![Selection Type 2](images/sel-sphere.png)

#### Cyl

The selection type produces a cylindrical selection. The `position 1` argument defines the mid-point of the cylinder 
and the `position 2` argument defines both the radius and the depth (height) of the cylinder. Only vertical circular 
cylinders are possible.

![Selection Type 2](images/sel-cyl.png)

#### Polyhedron

Alias: "Convex" and "Hull"

With this selection type you get a free polygonal selection. Unlike the `poly` selection, the height isn’t fixed.

#### Fuzzy

Alias: "Magic"

This selection type selects all blocks of the same material as your marked block. So if you click at an `orange_wool` 
block all `orange_wool` blocks that are connected to it are selected.

- With a left-click, you choose the first block / the first material. With the following right-clicks, you add to your choice.
- It checks the neighbor blocks with a pathfinder (top, bottom, side-blocks for each block separately) so it doesn't need a radius argument.

## Wand

With this command, you get the FAWE [Tool Item](../../tool-items/tool-items.md).

**Usage:** `//wand [-n]`

- First, you get the [Wand Tool Item](../../tool-items/tool-items.md#wand-tool-item).
- With `-n` you also get the [Navigation Tool Item](../../tool-items/tool-items.md#navigation-tool-item).

**Permission:** `worldedit.wand`

## Pos1 and Pos2

A different way to define the selection corner is through the use of the `//pos` commands. If no parameters are specified, 
the position will be set to the coordinates you are standing at (picture). Alternatively, you can define the coordinates 
explicitly with the `coordinates` argument. The argument follows this syntax: `<X>,<Y>,<Z>` or `<one value for X, Y and Z>`.

**Usage:** `//pos1 [coordinates]` and `//pos2 [coordinates]`

**Aliases:** `//1` and `//2`

**Permission:** `worldedit.selection.pos`

**Visual Example:**

![Example 1](images/pos.png)

## Hpos1 and Hpos2

This is the third way to define the selection corner. This will select the next solid block in your [crosshair](https://minecraft.wiki/w/File:HUD_example.png).

**Usage:** `//hpos1` and `//hpos2`

**Permission:** `worldedit.selection.hpos`

**Visual Example:**

![Example 1](images/hpos.png)

## Chunk

This command changes your selection type to the `cuboid` selection type and selects all the blocks in a given [chunk](https://minecraft.wiki/w/Chunk).

**Usage:**

`//chunk [-cs] [coordinates]`

- Without arguments, the chunk you are currently located in will be selected.
- The target chunk can be explicitly defined by either passing a block’s `x`, `y` and `z` coordinates,
- or by passing valid [chunk coordinates](https://minecraft.wiki/w/Chunk#Finding_chunk_edges) alongside the `-c` flag.
- The `-s` flag allows you to re-select all chunks of your current selection. In this case, no coordinates have to be specified.

**Permission:** `worldedit.selection.chunk`

## Shift

With the shift command you can shift your selection. Unlike the `//move` command, no blocks are moved (see picture).

**Usage:**

_Primary:_

`//shift <amount>`

- With the `amount` argument, you specify the number of blocks the selection is moved in the direction.
- A negative `amount` will invert your shift direction.

_Secondary:_

`//shift <amount> [direction]`

- To define your target direction, look to the direction or use the `direction` argument.

{% hint style="success" %}
You can find the list of valid direction arguments [here](../commands.md#direction-argument).
{% endhint %}

**Permission:** `worldedit.selection.shift`

**Visual Example:**

![Example 1](images/shift.png)

## Inset

With this command, you decrease your selection.

**Usage:**

_Primary:_

`//inset <amount>`

- Without any flags, you decrease your selection by the same amount on all sides (see picture).

_Secondary:_

`//inset [-hv] <amount>`

Alternatively, the decrease can be explicitly defined by:
- The `amount` of blocks for the horizontal line alongside the `-h` flag.
- The `amount` of blocks for the vertical line alongside the `-v` flag.

**Permission:** `worldedit.selection.inset`

**Visual Example:**

![Example 1](images/inset.png)

## Outset

With this command, you increase your selection.

**Usage:**

_Primary:_

`//outset <amount>`

- Without any flags, you increase your selection by the same amount on all sides (see picture).

_Secondary:_

`//outset [-hv] <amount>`

Alternatively, the increase can be explicitly defined by:
- The `amount` of blocks for the horizontal line alongside the `-h` flag.
- The `amount` of blocks for the vertical line alongside the `-v` flag.

**Permission:** `worldedit.selection.outset`

**Visual Example:**

![Example 1](images/outset.png)

## Contract

Comparable to the `inset` command, you can decrease your selection - but here for a specific direction. So the 
decrease will only be applied to one or two sides (see picture).

**Usage:**

_Primary:_

`//contract <amount> [direction]`

- With the `amount` argument, you specify the number of blocks by which the selection is decreased.
- To define your target direction, look to the direction or use the `direction` argument.

{% hint style="success" %}
You can find the list of valid direction arguments [here](../commands.md#direction-argument).
{% endhint %}

_Secondary:_

`//contract <amount> <reverse-amount> [direction]`

- A second `reverse-amount` will increase the selection for the inverted side.

**Permission:** `worldedit.selection.contract`

**Visual Example:**

![Example 1](images/contract.png)

## Expand

Comparable to the `outset` command, you can increase your selection - but here for a specific direction. So the 
increase will only be applied to one or two sides (see picture).

**Usage:**

_Primary:_

`//expand <amount> [direction]`

- With the `amount or "vert"` argument, you specify the number of blocks by which the selection is increased.
- To define your target direction, look to the direction or use the `direction` argument.
- With `vert` as the amount, the selection is expanded vertically over the full height of the world.

{% hint style="success" %}
You can find the list of valid direction arguments [here](../commands.md#direction-argument).
{% endhint %}

_Secondary:_

`//expand <amount or "vert"> <reverse-amount> [direction]`

- A second `reverse-amount` will decrease the selection for the inverted side.

**Permission:** `worldedit.selection.expand`

**Visual Example:**

![Example 1](images/expand.png)
