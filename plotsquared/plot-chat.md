---
description: Limit chat messages to the players on the same plot.
---

# Plot Chat

## Introduction

While a player is in plot chat, messages they send on a plot are only sent to the players on that plot. Players can switch plot chat on and off with `/plot toggle chat`, which requires the permission `plots.toggle.chat`.

Plot chat can be enabled or forced per world in the [world configuration](configuration/worlds.md). If it is forced, players cannot leave it. On individual plots, it can be disabled with the `chat` [flag](plot-flags.md), unless plot chat is forced.

## Boss bar

PlotSquared can show a boss bar to players while they are on a plot and their messages are sent to plot chat. It disappears when they leave the plot or turn plot chat off.

The boss bar is disabled by default. To enable it, set `plot-chat-bossbar` to `true` in PlotSquared's [`settings.yml`](configuration/settings.md) file:

```yaml
# Chat related settings
chat:
  # Whether a boss bar should be shown to players while they are on a plot and their messages are sent to plot chat.
  # The text can be changed with the lang key "chat.plot_chat_bossbar".
  plot-chat-bossbar: false
  # The color of the plot chat boss bar. One of: pink, blue, red, green, yellow, purple, white
  plot-chat-bossbar-color: "yellow"
  # The style of the plot chat boss bar. One of: progress, notched_6, notched_10, notched_12, notched_20
  plot-chat-bossbar-style: "progress"
```

If the color or style is invalid, `yellow` and `progress` are used.

### Changing the text

The text can be changed with the key `chat.plot_chat_bossbar` in the language file. The default is:

```json
"chat.plot_chat_bossbar": "<gold>Plot Chat</gold> <gray>(<world>;<plot_id>)</gray>"
```

The following placeholders are available:

* `<world>`: The name of the plot world
* `<plot_id>`: The ID of the plot the player is on
