---
description: Let players claim entire worlds as plots.
---

# Single plot worlds

## Introduction

With single plot worlds, every plot is a world of its own instead of a part of a shared plot world. PlotSquared creates the world when a player claims the plot.

This is not the same as a [single plot area](single-plot-area.md), which adds individual plots to an existing world. Both can be used on the same server, and so can regular plot worlds.

{% hint style="info" %}
Use PlotSquared 7.7.1 or newer. Claiming, visiting and deleting single plot worlds does not work reliably in older versions.
{% endhint %}

## Setup

1. Set `worlds` to `true` in PlotSquared's [`settings.yml`](../configuration/settings.md) file:

   ```yaml
   enabled-components:
     # Let players claim entire worlds with PlotSquared
     worlds: true
   ```
2. Restart the server.

PlotSquared then adds the plot area `*` to the [`worlds.yml`](../configuration/worlds.md) file. Its settings apply to all single plot worlds. The worlds are flat by default. To create empty worlds with a single bedrock block at `0, 0, 0` instead, set `void` to `true` and restart the server:

```yaml
worlds:
  '*':
    void: true
```

This only affects newly generated chunks.

## Usage

Put `*;` in front of the plot ID to use a single plot from anywhere:

* `/plot *;0;1 claim`: Claims the plot `0;1` and creates its world
* `/plot visit *;0;1`: Teleports you to the plot
* `/plot *;0;1 info`: Shows information about the plot

`/plot auto` claims the next free single plot if you are in a single plot world, or if the server has no other plot areas.

If you are already in a single plot world, or the server has no other plot areas, putting a plot ID in front of a command requires the permission `plots.admin.area.sudo`. Let players use `/plot auto` in that case.

The world of the plot `0;1` is named `0_1`. Don't use names like this for other worlds.

## Loading and unloading

The worlds are unloaded shortly after the last player leaves, and loaded again when someone visits the plot. Players who log out in a single plot world return there when they join again, even if `on-login` is disabled in the `settings.yml` file. This requires `persistent-meta`, which is enabled by default.

## Limitations

Some commands don't work on entire worlds and answer with "The plot is too large for this action!":

* `/plot clear`, `/plot merge` and `/plot unlink`
* `/plot copy`, `/plot move` and `/plot swap`
* `/plot set biome` and `/plot set <component>`
* `/plot schematic save`, `/plot schematic paste` and `/plot load`
* `/plot backup` and `/plot caps`

The `hide` flag of [PlotHider](../addons/plothider.md) can't be used either.

{% hint style="danger" %}
`/plot delete` deletes the entire world. As backups don't work for single plot worlds, it can't be restored. This also applies to plots deleted by plot expiry or by `/plot purge` with `clear:true`.
{% endhint %}
