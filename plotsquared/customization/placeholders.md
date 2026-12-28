---
description: Show plot information in other plugins with placeholders.
---

# Placeholders

## Introduction

{% hint style="info" %}
The placeholder integration allows you to display data from other plugins in specific locations in PlotSquared.
{% endhint %}

For example, with [FeatherBoard](https://www.spigotmc.org/resources/2691) you can create a scoreboard (sideboard) with the info about the plot you're standing on. And by using [PlaceholderAPI](https://www.spigotmc.org/resources/6245), you can do `/plot flag set greeting Welcome %player_name%` which translates to "Welcome Steve" when the player Steve enters a plot.  
The `Player` expansion from PlaceholderAPI is required to be installed.

Currently, (FeatherBoard and) PlaceholderAPI placeholders, can be used in the `greeting` and `farewell` flag of a plot.

## Setup

PlotSquared has explicit and official support for [PlaceholderAPI](https://www.spigotmc.org/resources/6245) and [MVdWPlaceholderAPI](https://www.spigotmc.org/resources/11182).

Follow the instructions of these placeholder systems to install it correctly.

{% hint style="info" %}
For the PlaceholderAPI placeholders of PlotSquared you don't need to download a PAPI expansion. As opposed to some other plugins, PlotSquared handles everything internally.
{% endhint %}

## Placeholder Deactivation in PlotSquared

Placeholders can be turned off in `settings.yml`:

```yaml
  external-placeholders: false
```

## Tips for specific plugins

### Chat-System

If you're using **EssentialsChat** and **PlaceholderAPI**, you must install [ChatInjector](https://www.spigotmc.org/resources/38327) in order for the placeholders to show up in the chat. However, please note it has been reported that ChatInjector might cause issues.

## PlotSquared placeholders

{% hint style="success" %}
If you think a placeholder for PlotSquared should be added, then please [raise an issue here](https://github.com/IntellectualSites/PlotSquared/issues/new/choose).
{% endhint %}

_Available placeholders in 6.0.0 onwards:_

| Placeholder                                       | Description                                                                                                           |
|---------------------------------------------------|-----------------------------------------------------------------------------------------------------------------------|
| `%plotsquared_currentplot_alias%`                 | Alias of the plot                                                                                                     |
| `%plotsquared_currentplot_owner%`                 | Owner of the plot                                                                                                     |
| `%plotsquared_currentplot_owners%`                | Owners of the plot (useful if multi-owner are used)                                                                   |
| `%plotsquared_currentplot_members%`               | Amount of players added and trusted to the plot                                                                       |
| `%plotsquared_currentplot_members_added%`         | Amount of players added to the plot                                                                                   |
| `%plotsquared_currentplot_members_added_list%`    | Display a list of added members                                                                                       |
| `%plotsquared_currentplot_members_trusted%`       | Amount of players trusted to the plot                                                                                 |
| `%plotsquared_currentplot_members_trusted_list%`  | Display a list of trusted members                                                                                     |
| `%plotsquared_currentplot_members_denied%`        | Amount of members denied from the plot                                                                                |
| `%plotsquared_currentplot_members_denied_list%`   | Display a list of denied members                                                                                      |
| `%plotsquared_currentplot_can_build%`             | Displays `true` or `false` whether the player has build rights on the plot                                            |
| `%plotsquared_world_name%`                        | Get the name of the world                                                                                             |
| `%plotsquared_has_plot%`                          | Displays `true` or `false` whether the player has a plot in any world                                                 |
| `%plotsquared_has_plot_(world or 'this')%`        | Displays `true` or `false` whether the player has plot in a specific world                                            |
| `%plotsquared_plot_count%`                        | Amount of plots of a player across all worlds                                                                         |
| `%plotsquared_plot_count_(world or 'this')%`      | Amount of plots for a player in a specific world                                                                      |
| `%plotsquared_plot_likes%`                        | Amount of likes a player received on all of their plots (see [below](#likes-and-dislikes))                            |
| `%plotsquared_plot_dislikes%`                     | Amount of dislikes a player received on all of their plots (see [below](#likes-and-dislikes))                         |
| `%plotsquared_base_plot_count%`                   | Amount of global plots of a player, counting merged plots as one                                                      |
| `%plotsquared_base_plot_count_(world or 'this')%` | Amount of plots for a player in a specific world, counting merged plots as one                                        |
| `%plotsquared_allowed_plot_count%`                | Amount of maximum plots a player can have (returns "infinite" if you have `plots.admin` or `plots.plot.*` permission) |
| `%plotsquared_currentplot_xy%`                    | Displays the X and Y ID of a plot (from the base plot if merged)                                                      |
| `%plotsquared_currentplot_x%`                     | Displays the X ID of a plot (from the base plot if merged)                                                            |
| `%plotsquared_currentplot_y%`                     | Displays the Y ID of a plot (from the base plot if merged)                                                            |
| `%plotsquared_currentplot_abs_xy%`                | Displays the X and Y ID of a plot (absolute = not base plot if merged)                                                |
| `%plotsquared_currentplot_abs_x%`                 | Displays the X ID of a plot (absolute = not base plot if merged)                                                      |
| `%plotsquared_currentplot_abs_y%`                 | Displays the Y ID of a plot (absolute = not base plot if merged)                                                      |
| `%plotsquared_currentplot_rating%`                | Displays the average rating of a plot                                                                                 |
| `%plotsquared_currentplot_biome%`                 | Displays the biome of a plot                                                                                          |
| `%plotsquared_currentplot_size%`                  | Displays the size of a merged plot                                                                                    |
| `%plotsquared_currentplot_creationdate%`          | Display the creation date of the plot                                                                                 |
| `%plotsquared_total_grants%`                      | Display the total amount of plot grants                                                                               |
| `%plotsquared_list_all%`                          | List of all plots on the server, sorted by creation date                                                              |
| `%plotsquared_list_forsale%`                      | List of all plots that are for sale, sorted by creation date                                                          |
| `%plotsquared_list_expired%`                      | List of all expired plots, sorted by creation date                                                                    |
| `%plotsquared_list_top%`                          | List of all plots, sorted by rating                                                                                   |
| `%plotsquared_list_shared%`                       | List of plots the player is added or trusted on, but does not own                                                     |
| `%plotsquared_list_mine%`                         | List of plots the player owns                                                                                         |
| `%plotsquared_list_(world or 'this')%`            | List of all plots in a specific world, sorted by creation date                                                        |
| `%plotsquared_list_(player)%`                     | List of plots owned by the specified player                                                                           |
| `%server_plot_count%`                             | Amount of all plots on the entire server                                                                              |
| `%server_plot_count_(world or 'this')%`           | Amount of all plots on the entire server in the specified world                                                       |
| `%server_base_plot_count%`                        | Amount of all plots on the entire server, counting merged plots as one                                                |
| `%server_base_plot_count_(world or 'this')%`      | Amount of all plots on the entire server in the specified world, counting merged plots as one                         |

### Global and per-world plot counts

`%plotsquared_plot_count%` and `%plotsquared_has_plot%` always cover all worlds, regardless of the `limit.global` setting in `settings.yml`.

To get the value for the world the player is currently in, use `%plotsquared_plot_count_this%` and `%plotsquared_has_plot_this%`. To get the value for a specific world, replace `this` with the name of the world, for example `%plotsquared_plot_count_plotworld%`. The per-world variants are only available with PlaceholderAPI.

{% hint style="info" %}
In previous versions, `%plotsquared_plot_count%` and `%plotsquared_has_plot%` only covered the current world if `limit.global` was set to `false`. If you relied on that, switch to the `this` variants.
{% endhint %}

### Likes and dislikes

`%plotsquared_plot_likes%` and `%plotsquared_plot_dislikes%` cover the plots a player owns across all worlds. Reactions on a merged plot are only counted once.

They only work if both of these options are set in the [settings.yml](../configuration/settings.md):

* `use-likes: true` in the `ratings` section. This is `false` by default, and both placeholders always show `0` until you enable it.
* `rating-cache: true` in the `enabled-components` section, which is the default. Without it, likes and dislikes from before the last server restart are not counted.

### Plot list placeholders

The `%plotsquared_list_...%` placeholders return a comma-separated list of plots, similar to `/plot list`:

* Each plot is shown by its alias, or by its area and ID if it has no alias, for example `MyPlot, plotworld;1;2`.
* A list contains at most 12 plots. Merged plots are listed as one.
* `%plotsquared_list_shared%` only includes plots the player is added to (not trusted on) while an owner of the plot is online.
* If no plots match, the `info.none` message from the language file is shown (`None` by default).

`%plotsquared_list_(world or 'this')%` and `%plotsquared_list_(player)%` are only available with PlaceholderAPI. They are empty if the name is neither a plot world nor a player PlotSquared can look up immediately. If a world and a player share the same name, the world is used.

{% hint style="warning" %}
Looking up these lists frequently, for example on a scoreboard that updates every second, can affect server performance. The impact depends on the number of plots that are looked up, so be careful with large lists such as `%plotsquared_list_all%` and `%plotsquared_list_top%`. The limit of 12 plots does not reduce it, because all matching plots are collected and sorted first.
{% endhint %}

## External placeholders

- [PlaceholderAPI placeholders](https://github.com/PlaceholderAPI/PlaceholderAPI/wiki/Placeholders)

- [MVdWPlaceholderAPI placeholders](https://www.spigotmc.org/wiki/mvdw-placeholders)
