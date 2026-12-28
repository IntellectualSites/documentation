---
description: Hide plots from other players.
---

# PlotHider

## Introduction

PlotHider is an official PlotSquared addon that hides plots from other players. A hidden plot looks like an empty hole, and players who can't see it can't enter it.

![A hidden plot, seen by another player as an empty hole](../images/plothider.png)

* [Download on Modrinth](https://modrinth.com/plugin/plothider)
* [Project on GitHub](https://github.com/IntellectualSites/plothider)

## Requirements

* A Paper or Spigot server on 1.21.11 or newer
* [PlotSquared](https://www.spigotmc.org/resources/77506)
* [ProtocolLib](https://github.com/dmulloy2/ProtocolLib/releases) 5.x. Minecraft 26.3 and newer need the `dev-build` release, 5.4.0 does not work there.

## Installation

1. Put PlotHider and ProtocolLib into your `plugins` folder.
2. Restart the server.

## Usage

PlotHider adds the [plot flag](../plot-flags.md) `hide`. Stand on your plot and use the following commands:

* `/plot flag set hide true`: Hides the plot
* `/plot flag remove hide`: Shows the plot again

Who can see and enter a hidden plot depends on the [membership tier](../plot-membership-tiers.md):

| Tier    | Can see and enter the plot          |
|---------|-------------------------------------|
| Owner   | Always                              |
| Trusted | Always                              |
| Member  | Only while the plot owner is online |
| Guest   | Never                               |
| Denied  | Never                               |

Players who are inside when the plot is hidden from them are moved to the road.

{% hint style="info" %}
Denied players can't see the plot even if the `hide` flag is not set.
{% endhint %}

## Permissions

* `plots.plothider.bypass`
  * See and enter hidden plots
  * Operators have this permission by default
* `plots.set.flag.hide.*`
  * Set the `hide` flag, in addition to the [general flag permissions](../plot-flags.md)

## Messages

The messages can be changed in `/plugins/PlotHider/lang/messages_en.json`.
