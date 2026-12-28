---
description: Show holograms at the signs of claimed plots.
---

# HoloPlots

## Introduction

HoloPlots is an official PlotSquared addon that shows a hologram at the sign location of every claimed plot. If configured, the head of the plot owner floats above it.

![A hologram above a plot sign, showing the plot ID and owner, with the owner's head above it](../images/holoplots.png)

* [Download on Modrinth](https://modrinth.com/plugin/holoplots)
* [Project on GitHub](https://github.com/IntellectualSites/HoloPlots)

## Requirements

* A Paper or Spigot server on 1.20.1 or newer, running Java 21 or newer
* [PlotSquared](https://www.spigotmc.org/resources/77506) 7.1.0 or newer
* One of the following hologram plugins:
  * [DecentHolograms](https://modrinth.com/plugin/decentholograms) 2.0.3 or newer
  * [FancyHolograms](https://modrinth.com/plugin/fancyholograms) 2.2.0 or newer, requires Paper. Version 3.x is not supported yet.

If both hologram plugins are installed, DecentHolograms is used.

{% hint style="warning" %}
HolographicDisplays is no longer supported.
{% endhint %}

## Installation

1. Put HoloPlots and one of the hologram plugins into your `plugins` folder.
2. Restart the server. The holograms appear on all claimed plots, no further setup is needed.

## Configuration

*Located in:* `/plugins/HoloPlots/settings.yml`

Restart the server to apply your changes.

| Option                           | Description                                                                                                         | Default            |
|----------------------------------|---------------------------------------------------------------------------------------------------------------------|--------------------|
| `spawn-player-head`              | Show the head of the plot owner above the hologram.                                                                 | `true`             |
| `use-resolvable-player-profiles` | Let the client load the head texture instead of the server. Requires Paper 1.21.7 or newer.                         | `true`             |
| `lines`                          | The lines of the hologram, see [below](#changing-the-text).                                                         | The plot sign text |
| `offset`                         | Height of the hologram above the sign location, in blocks.                                                          | `3`                |
| `skull-server-owned`             | Head shown on server plots, as a Base64 texture value or texture URL. Leave it empty to show none.                  | Empty              |
| `skull-everyone-owned`           | Head shown on plots owned by everyone (`*`), as a Base64 texture value or texture URL. Leave it empty to show none. | Empty              |

`skull-server-owned` and `skull-everyone-owned` are shown even if `spawn-player-head` is set to `false`.

### Changing the text

By default, the holograms show the same text as the plot signs. Each entry in `lines` is either a key from the PlotSquared language file or your own text, which supports [MiniMessage](https://docs.advntr.dev/minimessage/format.html):

```yaml
lines:
- "signs.owner_sign_line_1"
- "<gold>Owned by <owner></gold>"
```

The following placeholders are available:

* `<id>`: The ID of the plot
* `<owner>`: The name of the plot owner

### Disabling the plot signs

If you only want holograms, set `create_signs` to `false` in the `plot` section of your plot world in the [world configuration](../configuration/worlds.md).
