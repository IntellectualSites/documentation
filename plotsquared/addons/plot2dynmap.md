---
description: Show claimed plots on your Dynmap web map.
---

# Plot2Dynmap

## Introduction

Plot2Dynmap is an official PlotSquared addon that adds a marker around every claimed plot on your Dynmap web map. Clicking a marker shows the plot ID, alias, owner, trusted players, members, flags and more.

![Claimed plots outlined on the Dynmap web map, with a merged plot highlighted in blue](../images/plot2dynmap.png)

* [Download on Modrinth](https://modrinth.com/plugin/plot2dynmap)
* [Project on GitHub](https://github.com/IntellectualSites/Plot2Dynmap)

## Requirements

* A Paper or Spigot server on 1.20.1 or newer, running Java 21 or newer
* [PlotSquared](https://www.spigotmc.org/resources/77506) 7.x
* Dynmap, in a version that supports your server version. For Minecraft 26.1 and newer, use the [Dynmap Community Edition](https://github.com/webbukkit/dynmap/releases).

## Installation

1. Put Plot2Dynmap and Dynmap into your `plugins` folder.
2. Restart the server. The markers appear on the web map shortly after the start.

{% hint style="info" %}
Plot2Dynmap only adds the markers, the map itself is rendered by Dynmap. If you see plot markers on a black background, run `/dynmap fullrender <world>` to render the existing terrain.
{% endhint %}

## Configuration

*Located in:* `/plugins/Plot2Dynmap/config.yml`

Restart the server to apply your changes.

| Option                | Description                                                                       | Default            |
|-----------------------|-----------------------------------------------------------------------------------|--------------------|
| `update.period`       | Time between marker updates in seconds, at least `15`.                            | `300`              |
| `layer.name`          | Name of the marker layer on the web map.                                          | `PlotSquared`      |
| `layer.hidebydefault` | Hide the layer until it is enabled on the web map.                                | `false`            |
| `layer.layerprio`     | Position of the layer in the layer list.                                          | `0`                |
| `layer.minzoom`       | Minimum zoom level at which the markers are shown. `0` shows them at every level. | `0`                |
| `infowindow`          | HTML of the popup, see [below](#popup).                                           | All plot details   |
| `infoelement`         | HTML of a single entry in the popup. Supports `%key%` and `%values%`.             | Key and bold value |
| `plotstyle`           | Default style of the markers, see [below](#marker-styles).                        | Purple outline     |
| `custstyle`           | Style of single plots, see [below](#marker-styles).                               | Example entry      |
| `ownerstyle`          | Style of all plots of an owner, see [below](#marker-styles).                      | Example entry      |

### Popup

The following placeholders are available in `infowindow`:

`%id%`, `%creationdate%`, `%alias%`, `%owner%`, `%rating%`, `%trusted%`, `%members%`, `%denied%`, `%flags%`, `%biome%` and `%description%`

Plots with the `hide-info` [flag](../plot-flags.md) only show their ID.

{% hint style="info" %}
New placeholders are not added to an existing `infowindow` when you update the plugin. Add them yourself if you want to use them.
{% endhint %}

### Marker styles

`plotstyle` applies to all plots and supports the following options:

* `strokeColor`: Color of the outline, e.g. `'#6666CC'`
* `strokeOpacity`: Opacity of the outline, from `0` to `1`
* `strokeWeight`: Width of the outline
* `fillColor`: Color of the area
* `fillOpacity`: Opacity of the area, from `0` to `1`

You can override the style for certain plots. Options you leave out are taken from `plotstyle`. If a plot matches both sections, `custstyle` is used.

* `custstyle`: By plot ID (`1,2`), or by world and plot ID (`plotworld/1,2`). Merged plots use the ID shown in their popup.
* `ownerstyle`: By the name of the plot owner, or `-Server-` for server plots.

Both also support `label`, which changes the name shown for the marker:

```yaml
custstyle:
  1,2:
    strokeColor: '#00FF00'
    label: 'Spawn'
ownerstyle:
  -Server-:
    strokeColor: '#FF0000'
```
