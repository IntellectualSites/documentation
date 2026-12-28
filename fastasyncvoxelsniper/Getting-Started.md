---
description: Install FastAsyncVoxelSniper and use your first brush.
---

# Getting Started

## Requirements

* A Paper server on 1.21.1 or newer, running Java 21 or newer
* [FastAsyncWorldEdit](https://modrinth.com/plugin/fastasyncworldedit)

## Installation

Place FastAsyncVoxelSniper and FastAsyncWorldEdit in the `plugins` folder and restart the server.

To use FastAsyncVoxelSniper, you need the permission `voxelsniper.sniper` and the [permission of the brush](./Permissions.md#brushes).

## Your First Snipe

1. Hold an arrow or gunpowder in your main hand.
2. Select a brush, its size and a block, e.g. with `/b b` (ball), `/b 5` and `/v stone`.
3. Look at a block and right-click. This also works from a distance.

The arrow and the gunpowder often do different things. For example, many brushes use the block you click with the arrow, and the block in front of it with the gunpowder. The description of each brush explains the difference.

{% hint style="success" %}
Made a mistake? Use `//undo` from FastAsyncWorldEdit. Fireballs, lightning, teleports and punishments cannot be undone.
{% endhint %}

Use `/d` to reset your settings, and `/vs toggle` if you want to use arrows and gunpowder normally. You can also use [other items as tools](./Commands.md#toolkits).

## Select Blocks by Clicking

Instead of using `/v` and `/vr`, you can crouch and click a block:

| Action               | Arrow                              | Gunpowder                                 |
|----------------------|------------------------------------|-------------------------------------------|
| Crouch + left-click  | Sets `/v` to the type of the block  | Sets `/v` to the whole state of the block  |
| Crouch + right-click | Sets `/vr` to the type of the block | Sets `/vr` to the whole state of the block |

For example, if you click stairs, the arrow selects stairs with their default direction, while the gunpowder also keeps the direction of the clicked stairs. Crouch and left-click the air to reset `/v`.
