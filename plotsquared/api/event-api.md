---
description: Listen to, modify and cancel PlotSquared events.
---

# Event API

## Introduction

PlotSquared uses the [Guava EventBus](https://github.com/google/guava/wiki/EventBusExplained) to register listeners and dispatch events. PlotSquared events are not Bukkit events, so `@EventHandler` and `PluginManager#registerEvents` don't work for them.

If you don't have access to the API yet, see [Getting an instance](api-documentation.md#getting-an-instance).

## Registering a Listener

Add the `@Subscribe` annotation from the `com.google.common.eventbus` package to a public method with the event as its only parameter:

```java
import com.google.common.eventbus.Subscribe;
import com.plotsquared.core.events.PlayerEnterPlotEvent;
import org.bukkit.entity.Player;

public class P2Listener {

    @Subscribe
    public void onPlayerEnterPlot(PlayerEnterPlotEvent event) {
        Player player = (Player) event.getPlotPlayer().getPlatformPlayer();
        player.sendMessage("You entered plot " + event.getPlot().getId());
    }

}
```

Then register an instance of the class in your `onEnable` method:

```java
new PlotAPI().registerListener(new P2Listener());
```

{% hint style="info" %}
Guava is provided by the server. Don't include or relocate it in your plugin, otherwise PlotSquared doesn't recognize your `@Subscribe` annotations.
{% endhint %}

A few differences to Bukkit events:

* There are no priorities. If several listeners change the same event, the last one wins.
* Listening to a parent class, such as `PlotEvent`, calls your method for all events extending it.
* If your listener throws an exception, it is logged and the action continues as if your listener didn't exist.

## Cancelling and forcing actions

Events implementing `CancellablePlotEvent` have a `Result`, which you can change with `setEventResult`:

| Result | Effect |
|---|---|
| `DENY` | The action doesn't happen. In most cases, the player is told that it was denied. |
| `ACCEPT` or `null` | The action continues with the usual checks. |
| `FORCE` | The action skips some of the usual checks, such as permissions or the plot limit. |

`FORCE` is only supported when claiming, buying, merging, unlinking, clearing, deleting, moving or swapping plots, when marking them as done, when changing their owner and when changing flags with `/plot flag`. In all other cases, it's the same as `ACCEPT`. Which checks are skipped depends on the command, so look at its source code before you use it.

To keep the decision of other plugins, only set a result if you want to change it.

## Event List

All events are in the package `com.plotsquared.core.events`, see the [Javadoc](https://intellectualsites.github.io/plotsquared-javadocs/core/com/plotsquared/core/events/package-summary.html) for their methods. Events in its subpackage `post` are called after the action and can't be cancelled.

### Claiming and owning plots

| Event | Called when | Cancellable |
|---|---|---|
| `PlayerClaimPlotEvent` | A player uses `/plot claim`. You can change the schematic. | Yes |
| `PlayerAutoPlotEvent` | A player uses `/plot auto`. You can change the size and schematic. `getPlot()` is always `null`, because no plot has been selected yet. | Yes |
| `PlayerAutoPlotsChosenEvent` | The plots for `/plot auto` have been selected. You can replace the list. | By setting an empty list |
| `PlotClaimedNotifyEvent` | A plot is about to be claimed, by either command or the API | No |
| `PostPlayerAutoPlotEvent` | A plot was claimed with `/plot auto` | No |
| `PlayerPlotLimitEvent` | The plot limit of a player is calculated. You can change the limit. | No |
| `PlayerBuyPlotEvent` | A player tries to buy a plot. You can change the price. | Yes |
| `PostPlayerBuyPlotEvent` | A player bought a plot | No |
| `PlotChangeOwnerEvent` | The owner of a plot is changed with `/plot setowner`. You can change the new owner. | Yes |
| `PostPlotChangeOwnerEvent` | The owner of a plot was changed | No |

### Players

| Event | Called when | Cancellable |
|---|---|---|
| `PlayerEnterPlotEvent` | A player enters a plot, including unclaimed ones | No |
| `PlayerLeavePlotEvent` | A player leaves a plot | No |
| `PlayerTeleportToPlotEvent` | PlotSquared teleports a player to a plot. You can change the target location. | Yes |

### Members

These events were added in version 7.6.0. `getPlayer()` is the UUID of the affected player, `getInitiator()` the player who made the change, which can be `null`.

| Event | Called when | Cancellable |
|---|---|---|
| `PlayerPlotAddEvent` | A player is about to be added | Yes |
| `PlayerPlotTrustEvent` | A player is about to be trusted | Yes |
| `PlayerPlotDenyEvent` | A player is about to be denied | Yes |
| `PlayerPlotRemoveEvent` | A player is about to be removed from any of these lists | Yes |
| `PostPlayerPlotAddedEvent` | The list of added players was changed | No |
| `PostPlayerPlotTrustedEvent` | The list of trusted players was changed | No |
| `PostPlayerPlotDeniedEvent` | The list of denied players was changed | No |

{% hint style="warning" %}
`PlayerPlotHelperEvent`, `PlayerPlotTrustedEvent` and `PlayerPlotDeniedEvent` are deprecated since version 7.6.0 and will be removed. Use `PostPlayerPlotAddedEvent`, `PostPlayerPlotTrustedEvent` and `PostPlayerPlotDeniedEvent` instead.
{% endhint %}

### Changing plots

| Event | Called when | Cancellable |
|---|---|---|
| `PlotClearEvent` | A player uses `/plot clear` | Yes |
| `PostPlotClearEvent` | A plot was cleared with `/plot clear` | No |
| `PlotDeleteEvent` | A player uses `/plot delete` | Yes |
| `PostPlotDeleteEvent` | A plot was deleted with `/plot delete` | No |
| `PlotMergeEvent` | Plots are about to be merged. You can change the direction and the maximum size. | Yes |
| `PlotAutoMergeEvent` | Several plots claimed with `/plot auto` are about to be merged | Yes |
| `PostPlotMergeEvent` | Plots were merged | No |
| `PlotUnlinkEvent` | A merged plot is about to be split. `getReason()` tells you why. Also called when a plot is cleared or deleted, even if it isn't merged. | Yes, but this doesn't prevent the plot from being cleared or deleted |
| `PostPlotUnlinkEvent` | A merged plot was split | No |
| `PlotMoveEvent` | A player uses `/plot move`. You can change the destination. Added in version 7.7.0. After version 7.7.0, also called for every plot moved by `/plot condense`, once per merged plot. | Yes. `/plot condense` skips the plot. |
| `PostPlotMoveEvent` | A plot was moved. Added in version 7.7.0. | No |
| `PlotSwapEvent` | A player uses `/plot swap`. You can change the target. Added in version 7.7.0. | Yes |
| `PostPlotSwapEvent` | Two plots were swapped. Added in version 7.7.0. | No |
| `PlotComponentSetEvent` | A component, such as the wall, is about to be changed. You can change the component and pattern. | No |
| `PlotFlagAddEvent` | A flag is about to be set | Yes |
| `PlotFlagRemoveEvent` | A flag is about to be removed | Yes |
| `PlotDoneEvent` | A player marks a plot as done | Yes |
| `PlotRateEvent` | A player rates a plot. You can change the rating. | Yes. Up to version 7.6.1, the result is ignored, set the rating to `null` instead. |

### Entities

| Event | Called when | Cancellable |
|---|---|---|
| `RemoveRoadEntityEvent` | An entity is about to be removed from the road | Yes |

## Examples

These examples are methods of a listener class, as shown in [Registering a Listener](#registering-a-listener).

### Prevent players from claiming plots

`/plot claim` and `/plot auto` have separate events, so you need to listen to both:

```java
@Subscribe
public void onClaim(PlayerClaimPlotEvent event) {
    if (!isAllowedToClaim(event.getPlotPlayer())) {
        event.setEventResult(Result.DENY);
    }
}

@Subscribe
public void onAuto(PlayerAutoPlotEvent event) {
    if (!isAllowedToClaim(event.getPlayer())) {
        event.setEventResult(Result.DENY);
    }
}

private boolean isAllowedToClaim(PlotPlayer<?> player) {
    return player.hasPermission("myplugin.claim");
}
```

### React to a claimed plot

`PlayerClaimPlotEvent` is called before the remaining checks, so the claim can still fail. Use `PlotClaimedNotifyEvent` to react to claimed plots, and wait a tick, as the claim isn't finished when it is called:

```java
@Subscribe
public void onClaimed(PlotClaimedNotifyEvent event) {
    Plot plot = event.getPlot();
    TaskManager.runTaskLater(() -> {
        if (plot.hasOwner()) {
            Bukkit.getLogger().info("Plot " + plot + " was claimed by " + plot.getOwner());
        }
    }, TaskTime.ticks(1L));
}
```

### Give players additional plots

```java
@Subscribe
public void onPlotLimit(PlayerPlotLimitEvent event) {
    if (event.player().hasPermission("myplugin.bonusplots")) {
        event.limit(event.limit() + 5);
    }
}
```

This event is called whenever the limit is needed, so keep your listener fast.

### Give a discount on plots

```java
@Subscribe
public void onBuy(PlayerBuyPlotEvent event) {
    if (event.getPlotPlayer().hasPermission("myplugin.discount")) {
        event.setPrice(event.price() * 0.9);
    }
}
```

### Change where players are teleported to

```java
@Subscribe
public void onTeleport(PlayerTeleportToPlotEvent event) {
    if (event.getCause() == TeleportCause.COMMAND_VISIT) {
        event.setLocationTransformer(location -> location.add(0, 5, 0));
    }
}
```

### Prevent players from being trusted

```java
@Subscribe
public void onTrust(PlayerPlotTrustEvent event) {
    // Don't allow trusting players on plots with PvP enabled
    if (event.getPlot().getFlag(PvpFlag.class)) {
        event.setEventResult(Result.DENY);
    }
}
```

### React to a changed flag

The flag events are called before the change. `getFlag()` tells you which flag is affected, but when using `/plot flag set` or `/plot flag add`, it doesn't contain the new value yet. Wait a tick and get the value from the plot:

```java
@Subscribe
public void onFlagAdd(PlotFlagAddEvent event) {
    if (!(event.getFlag() instanceof PvpFlag)) {
        return;
    }
    Plot plot = event.getPlot();
    TaskManager.runTaskLater(() -> {
        boolean pvp = plot.getFlag(PvpFlag.class);
        // Do something with the new value
    }, TaskTime.ticks(1L));
}
```

## Things to know

### Threads

Events are called on the thread that performs the action, which isn't always the main thread. Events about members, for example, can be called from another thread if the name of a player had to be looked up first. Use `TaskManager.runTask` or the Bukkit scheduler before you access worlds or entities.

### Changes through the API

Most events are called by the commands of PlotSquared, not by the API methods. `plot.setFlag(...)` doesn't call `PlotFlagAddEvent` and `plot.addTrusted(...)` doesn't call `PlayerPlotTrustEvent`, for example. If your plugin changes plots this way, other plugins aren't notified.
