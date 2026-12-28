---
description: How PlotSquared stores player UUIDs, and what to know before you change the mode.
---

# UUID modes

PlotSquared stores the owners, trusted players and members of a plot by their UUID. By default, it uses the UUID that the server gives the player, so you do not have to configure anything.

## Modes

The mode is set in the `uuid` section of the [`settings.yml`](configuration/settings.md). Restart the server after changing it.

| Mode | `offline` | `force-lowercase` | UUID |
| --- | --- | --- | --- |
| Default | `false` | `false` | The UUID provided by the server |
| Offline | `true` | `false` | Based on the player name, case-sensitive |
| Lowercase | `true` | `true` | Based on the lowercase player name |

With the default mode, the UUID comes from Mojang if `online-mode` is enabled in the `server.properties`. If it is disabled, the server creates the UUID from the player name.

## Using a proxy

If you use a proxy such as Velocity, set up [player information forwarding](https://docs.papermc.io/velocity/player-information-forwarding/). The server then receives the correct UUID from the proxy, and the default mode works.

## Changing the mode

{% hint style="danger" %}
PlotSquared does not convert existing plots. If the UUID of a player changes, they lose access to their plots, because the plots still belong to the old UUID. This also happens if you change `online-mode` or the forwarding of your proxy.
{% endhint %}

The `/plot uuidconvert` command from older versions no longer exists. Choose the mode before players claim plots, and back up your [database](configuration/storage.md) before you change it on an existing server.

To give a single plot to the new UUID of a player, stand on the plot and use `/plot setowner <player>`.
