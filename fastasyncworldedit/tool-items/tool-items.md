---
description: Use and configure the tool items of FAWE.
---

# Tool Item

## Navigation Tool Item

One way of teleporting with FAWE is through the use of a "navigation-item". By default, this is the
vanilla `compass`. The item is changeable in the `worldedit-config.yml`:

```yaml
navigation-wand:
  item: minecraft:compass
  max-distance: 100
```

With a left-click you execute the [Jumpto](../commands/navigation/navigation.md#jumpto) command, and with a right-click you execute the [Thru](../commands/navigation/navigation.md#thru) command.

The FAWE tool items (including the navigation tool) can be obtained e.g. via the normal creative inventory or with the `//wand -n` command (see [Wand](../commands/selection/selection.md#wand)).

**Permissions:**
- `worldedit.navigation.jumpto.tool`
- `worldedit.navigation.thru.tool`

![Compass](images/compass.png)

## Wand Tool Item

Positions are defined in various ways. One of these ways is through the use of a "wand-item". By default, this is the
vanilla `wooden_axe`. The item is changeable in the `worldedit-config.yml`:

```yaml
wand-item: minecraft:wooden_axe
```

Left-clicking a block with this wand-item defines the primary position (aka "pos1") and right click defines the secondary
position(s) (aka "pos2").

The FAWE tool items can be obtained e.g. via the normal creative inventory or with the `//wand [-n]` command (see [Wand](../commands/selection/selection.md#wand)).

![Wooden-Axe](images/wooden_axe.png)


## Far Wand

Positions are defined the same way as with the Wand Tool Item but with infinite range and with any other tool.

Take a tool in main hand. Left-clicking a block with this farwand-item defines the primary position (aka "pos1") and right click defines the secondary
position(s) (aka "pos2").

The farwand tool items can be obtained e.g. via the command `/tool farwand` or `/farwand` with a tool in hand.

**Permission:**
- `worldedit.tool.farwand`
