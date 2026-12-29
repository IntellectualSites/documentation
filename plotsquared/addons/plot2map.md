---
description: Show claimed plots on your Dynmap or squaremap web map.
---

# Plot2Map

## Introduction

Plot2Map is an official PlotSquared addon that adds a marker around every claimed plot on your Dynmap or squaremap web map. Clicking a plot shows its ID, alias, owner, trusted players, members, flags and more.

![Claimed plots outlined on squaremap, with the summary shown when hovering over a plot](../images/plot2map.png)

* [Download on Modrinth](https://modrinth.com/plugin/plot2map)
* [Project on GitHub](https://github.com/IntellectualSites/Plot2Map)

{% hint style="info" %}
This page describes Plot2Map 8 and newer. Older versions are called Plot2Dynmap, only support Dynmap and have a different configuration. See [below](#updating-from-plot2dynmap) for how to update.
{% endhint %}

## Requirements

* A Paper or Spigot server on 1.20.1 or newer, running Java 21 or newer
* [PlotSquared](https://www.spigotmc.org/resources/77506) 7.x
* At least one of the following web maps, in a version that supports your server version:
  * Dynmap. For Minecraft 26.1 and newer, use the [Dynmap Community Edition](https://github.com/webbukkit/dynmap/releases).
  * [squaremap](https://modrinth.com/plugin/squaremap), requires Paper

If both web maps are installed, the plots are shown on both.

## Installation

1. Put Plot2Map and one of the web maps into your `plugins` folder.
2. Restart the server. The markers appear on the web map shortly after the start.

{% hint style="info" %}
Plot2Map only adds the markers, the map itself is rendered by Dynmap or squaremap. If you see plot markers on a black background, run `/dynmap fullrender <world>` or `/squaremap fullrender <world>` to render the existing terrain.
{% endhint %}

### Updating from Plot2Dynmap

1. Stop the server and delete the old Plot2Dynmap jar from your `plugins` folder. Plot2Map disables itself if both plugins are loaded.
2. Put Plot2Map into your `plugins` folder and start the server.

The settings and styles of `/plugins/Plot2Dynmap/config.yml` are taken over on the first start, as long as there is no config for Plot2Map yet. You can delete the old folder afterwards.

{% hint style="warning" %}
Changes to `infowindow` and `infoelement` are not taken over, as the popup has a new format. Use the [`popup` section](#popup-and-hover-card) instead.
{% endhint %}

## Commands

| Command           | Description                                                                              | Permission                 | Default |
|-------------------|------------------------------------------------------------------------------------------|----------------------------|---------|
| `/plotmap [plot]` | Shows a link that opens the plot you are standing on, or the given plot, on the web map. | `plot2map.command.plotmap` | `true`  |

The command needs the public address of your web map, which you can set in the `links` section of the configuration:

```yaml
links:
  squaremap: 'https://map.example.com'
  dynmap: ''
```

## Configuration

*Located in:* `/plugins/Plot2Map/config.yml`

Restart the server to apply your changes.

| Option            | Description                                                                                               | Default                    |
|-------------------|-----------------------------------------------------------------------------------------------------------|----------------------------|
| `update.period`   | Time between marker updates in seconds, at least `15`.                                                    | `300`                      |
| `update.onchange` | Also update the markers a few seconds after a plot is claimed, merged, deleted or changed in another way. | `true`                     |
| `layers`          | The layers for player and server plots, see [below](#layers).                                             | `Plots` and `Server plots` |
| `links.squaremap` | Public address of your squaremap web map, used by `/plotmap`.                                             | Empty                      |
| `links.dynmap`    | Public address of your Dynmap web map, used by `/plotmap`.                                                | Empty                      |
| `popup`           | HTML shown when clicking a plot, see [below](#popup-and-hover-card).                                      | All plot details           |
| `hover`           | HTML shown when hovering over a plot, see [below](#popup-and-hover-card). Only supported by squaremap.    | Title, ID and owner        |
| `heads.enabled`   | Show the head of the plot owner in the popup.                                                             | `false`                    |
| `heads.url`       | Address of the head images. Supports `%uuid%` and `%name%`.                                               | mc-heads.net               |
| `plotstyle`       | Default style of the plots, see [below](#plot-styles).                                                    | Purple outline             |
| `custstyle`       | Style of single plots, see [below](#plot-styles).                                                         | Empty                      |
| `ownerstyle`      | Style of all plots of an owner, see [below](#plot-styles).                                                | Star icon for server plots |

{% hint style="info" %}
New aliases are not shown immediately, but with the next periodic update.
{% endhint %}

{% hint style="warning" %}
If you enable `heads`, the browsers of everyone viewing your map load the images from the website in `heads.url`.
{% endhint %}

### Layers

Player and server plots are separate layers, which can be toggled on the web map. `layers.players` and `layers.server` both support the following options:

* `name`: Name of the layer on the web map
* `hidebydefault`: Hide the layer until it is enabled on the web map
* `layerprio`: Position of the layer in the layer list
* `minzoom`: Minimum zoom level at which the plots are shown. `0` shows them at every level. Only supported by Dynmap.

### Popup and hover card

![The details of a plot, shown when clicking it](../images/plot2map-popup.png)

`popup` supports the following options:

* `html`: HTML of the popup. `%details%` is replaced with the entries listed in `details`.
* `details`: The entries to show, in this order. Entries without a value are left out.
* `detail`: HTML of a single entry. Supports `%key%` and `%value%`.
* `hidden`: HTML of the popup for plots with the `hide-info` [flag](../plot-flags.md)

`hover` supports `html` and `hidden` in the same way. Leave `html` and `hidden` empty to disable the hover card.

For example, to only show the description, owner and members in the popup:

```yaml
popup:
  details: [ description, owner, members ]
```

The following placeholders are available in `html`:

| Placeholder                                                                                                                | Description                                                                                 |
|----------------------------------------------------------------------------------------------------------------------------|---------------------------------------------------------------------------------------------|
| `%title%`                                                                                                                  | The label or alias of the plot, or `Plot 1,2` if it has none                                |
| `%subtitle%`                                                                                                               | `Plot 1,2`, or empty if that is already the title                                           |
| `%id%`                                                                                                                     | The plot ID                                                                                 |
| `%world%`                                                                                                                  | The name of the world                                                                       |
| `%head%`                                                                                                                   | The head of the plot owner, or empty if `heads` is disabled                                 |
| `%alias%`, `%owner%`, `%trusted%`, `%members%`, `%denied%`, `%flags%`, `%rating%`, `%biome%`, `%created%`, `%description%` | The plot details. Except for `%alias%`, they can also be used in `details`, without the `%` |

Only `%title%`, `%subtitle%`, `%id%` and `%world%` are available in `hidden`.

### Plot styles

`plotstyle` applies to all plots and supports the following options:

* `strokeColor`: Color of the outline, e.g. `'#6666CC'`
* `strokeOpacity`: Opacity of the outline, from `0` to `1`
* `strokeWeight`: Width of the outline
* `fillColor`: Color of the area
* `fillOpacity`: Opacity of the area, from `0` to `1`
* `icon`: File name of an icon shown in the center of the plot, see [below](#icons)

You can override the style for certain plots. Options you leave out are taken from `plotstyle`. If a plot matches both sections, only `custstyle` is used.

* `custstyle`: By plot ID (`1,2`), or by world and plot ID (`plotworld/1,2`). Merged plots use the ID shown in their popup.
* `ownerstyle`: By the name of the plot owner, or `-Server-` for server plots.

Both also support `label`, which changes the title of the plot:

```yaml
custstyle:
  1,2:
    strokeColor: '#00FF00'
    label: 'Spawn'
    icon: 'star.png'
ownerstyle:
  -Server-:
    strokeColor: '#FF0000'
```

### Icons

Icons are images in the `/plugins/Plot2Map/icons` folder. `star.png` is included and shown on server plots by default. To use your own icon, put a PNG file into the folder and set its file name as `icon`. Icons are shown with a size of 16x16 pixels.

To not show an icon on server plots, remove the `icon` option from `-Server-` in `ownerstyle`.
