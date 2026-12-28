---
description: Teleport through walls, between floors and to blocks.
---

# Navigation Commands

## Jumpto

With this command, you teleport to a specific position.

To prevent you from getting stuck, you will be teleported on top of the next solid block above (vertically) that has two free blocks above it.

**Usage:**
`//jumpto [-f] [<world>,<x>,<y>,<z>]`

- By default, the target position is the block in your [crosshair](https://minecraft.wiki/w/File:HUD_example.png).
- Alternatively, you can define the target position with `<world>,<x>,<y>,<z>`.

**Aliases:**
`//j`

**Permissions:**
`worldedit.navigation.jumpto.command`

**Visual Example:**

![Example 1](images/jumpto-topblock.png)

## Unstuck

With this command, you can escape from being stuck inside a block.

Similar to `//jumpto`, you will teleport to the nearest solid block above (vertically) that also has two air blocks above it.

**Usage:**
`//unstuck`

**Permissions:**
`worldedit.navigation.unstuck`

## Thru

With this command, you pass through walls in your [crosshair](https://minecraft.wiki/w/File:HUD_example.png) direction.

For this command, you have to stand in front of a wall. The maximum teleport distance is 6 blocks. Thus, the wall may
be up to 5 blocks deep.

**Usage:**
`//thru`

**Permissions:**
`worldedit.navigation.thru.command`

**Visual Example:**

![Example 1](images/thru.png)

## Ascend

With this command, you can teleport up a specified number of floors.

You will be teleported up to the next solid block in the vertical which has two air blocks above it for a place to stay.
The distance between the floors is irrelevant.

**Usage:**
`//ascend [levels]`

- With the `levels` argument, you specify the number of floors to which you are teleported up. Without this argument, `levels` is "1".

**Permissions:**
`worldedit.navigation.ascend`

**Visual Example:**

![Example 1](images/ascend.png)

## Descend

With this command, you can teleport down a specified number of floors.

You will be teleported down to the next solid block in the vertical which has two air blocks above it for a place to stay.
The distance between the floors is irrelevant.

**Usage:**
`//descend [levels]`

- With the `levels` argument, you specify the number of floors to which you are teleported down. Without this argument, `levels` is "1".

**Permissions:**
`worldedit.navigation.descend`

**Visual Example:**

![Example 1](images/descend.png)

## Up

With this command, you can teleport upwards by the specified `distance`.

**Usage:**
`//up [-fg] <distance>`

- By default, you will stand on a glass block to keep you still.

**Permissions:**
`worldedit.navigation.up`

**Visual Example:**

![Example 1](images/up.png)

## Ceil

With this command, you can teleport under the closest ceiling above you.

**Usage:**
`//ceil [-fg] [clearance]`

- By default, you will stand on a glass block to keep you still.
- With the `clearance` option you can specify a distance between your head and the ceiling. The default distance is 0, so you won’t have any clearance above your head.

**Permissions:**
`worldedit.navigation.ceiling`

**Visual Example:**

![Example 1](images/ceil.png)
