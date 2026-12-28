---
description: Code examples for players, plots, members, messages and placeholders.
---

# API Examples

These examples assume that you have [set up the dependency](api-documentation.md#maven-and-gradle-examples) and that PlotSquared is enabled.

## Players and locations

PlotSquared has its own player and location types. To convert them from and to Bukkit:

```java
// Bukkit player -> PlotPlayer
PlotPlayer<?> plotPlayer = PlotPlayer.from(bukkitPlayer);

// PlotPlayer -> Bukkit player
Player player = (Player) plotPlayer.getPlatformPlayer();

// Bukkit location <-> PlotSquared location, requires the Bukkit module
com.plotsquared.core.location.Location location = BukkitUtil.adapt(bukkitLocation);
org.bukkit.Location converted = BukkitUtil.adapt(location);

// Without the Bukkit module
com.plotsquared.core.location.Location created = com.plotsquared.core.location.Location.at("plotworld", 10, 64, 10);
```

`PlotAPI#wrapPlayer` returns the `PlotPlayer` for a UUID or name, or `null` if PlotSquared doesn't know the player, for example because they are offline.

{% hint style="info" %}
`PlotPlayer#getUUID()` can differ from the UUID Bukkit uses, depending on the configuration of PlotSquared. Use the UUID from the `PlotPlayer` when you work with plots.
{% endhint %}

## Getting a plot

```java
// The plot a player is standing on, null if they are on a road or outside a plot area
Plot current = plotPlayer.getCurrentPlot();

// The plot at a location, null if there is a road or no plot area
Plot plot = location.getPlot();

// Same as above, but also null if the plot isn't claimed
Plot owned = location.getOwnedPlot();

// A plot by its ID
for (PlotArea area : new PlotAPI().getPlotAreas("plotworld")) {
    Plot byId = area.getPlot(PlotId.of(1, 2));
}
```

{% hint style="warning" %}
`getPlot` returns a plot object for unclaimed plots too. Use `plot.hasOwner()` to check whether it's claimed.
{% endhint %}

All of these methods return the base plot if the plot is merged. See [Merged plots and base plots](api-documentation.md#merged-plots-and-base-plots).

## Checking access

```java
UUID uuid = plotPlayer.getUUID();

boolean owner = plot.isOwner(uuid);
boolean allowed = plot.isAdded(uuid);
boolean denied = plot.isDenied(uuid);
```

`isAdded` is what you want in most cases. It returns `true` for the owner, for trusted players, and for added players while an owner is online, matching the [membership tiers](../plot-membership-tiers.md).

This helper only allows players to use a feature on plots they have access to:

```java
import com.plotsquared.core.location.Location;
import com.plotsquared.core.player.PlotPlayer;
import com.plotsquared.core.plot.Plot;
import com.plotsquared.bukkit.util.BukkitUtil;
import org.bukkit.entity.Player;

public final class PlotAccess {

    public static boolean canUse(Player player, org.bukkit.Location target) {
        Location location = BukkitUtil.adapt(target);
        if (!location.isPlotArea()) {
            return true; // Not managed by PlotSquared
        }
        Plot plot = location.getOwnedPlot();
        if (plot == null) {
            return false; // Road or unclaimed plot
        }
        return plot.isAdded(PlotPlayer.from(player).getUUID());
    }

}
```

## Searching plots

`PlotQuery` finds plots by one or more criteria:

```java
// All plots of a player in a world, counting merged plots as one
List<Plot> plots = PlotQuery.newQuery()
        .inWorld("plotworld")
        .ownedBy(uuid)
        .whereBasePlot()
        .asList();

// The ten best rated plots
List<Plot> top = PlotQuery.newQuery()
        .allPlots()
        .whereBasePlot()
        .withSortingStrategy(SortingStrategy.SORT_BY_RATING)
        .asStream()
        .limit(10)
        .toList();

// Any other condition
int withPvp = PlotQuery.newQuery()
        .whereBasePlot()
        .thatPasses(plot -> plot.getFlag(PvpFlag.class))
        .count();
```

`inWorld`, `inArea`, `allPlots` and similar methods select where to search, so only the last one you call takes effect. All other criteria are combined. The order of the results is only kept by `asList` and `asStream`, not by `asSet`.

Queries run on the calling thread and look at every plot in the selected areas. Avoid running them frequently on large servers.

## Changing members

```java
plot.addTrusted(uuid);
plot.addMember(uuid);
plot.addDenied(uuid);

plot.removeTrusted(uuid);
plot.removeMember(uuid);
plot.removeDenied(uuid);
```

The changes are saved to the database and apply to all plots of a merged plot. Use `DBFunc.EVERYONE` as UUID to add everyone, equal to `*` in commands.

A player should only be in one of the lists, so remove them from the others first. These methods don't check permissions or limits, and don't call the matching [events](event-api.md).

## Claiming, clearing and deleting plots

Run these on the main thread:

```java
// Claim an unowned plot for a player, without teleporting them
if (plot.canClaim(plotPlayer)) {
    plot.claim(plotPlayer, false, null, true, false);
}

// Reset the terrain, but keep the owner and settings
plot.getPlotModificationManager().clear(false, false, plotPlayer, () -> {
    // The plot has been cleared
});

// Reset the terrain and unclaim the plot
plot.getPlotModificationManager().deletePlot(plotPlayer, () -> {
    // The plot has been deleted
});

// Unclaim the plot, but keep the terrain
plot.unclaim();
```

Clearing and deleting take some time. The method returns before they are done, so put everything that depends on them into the callback.

`canClaim` checks whether the plot is available to the player, but not whether they have reached their plot limit. Compare `plotPlayer.getPlotCount()` with `plotPlayer.getAllowedPlots()` for this.

{% hint style="danger" %}
Clearing and deleting a plot can't be undone, and the API doesn't ask for confirmation.
{% endhint %}

## Teleporting players

```java
plot.teleportPlayer(plotPlayer, success -> {
    if (!success) {
        // The teleport was denied, by another plugin for example
    }
});
```

This respects the plot home and the teleport delay from the `settings.yml`. If there is a delay, the callback is called when the delay starts.

## Storing data on a plot

* `plot.setMeta(key, value)` and `plot.getMeta(key)` keep data in memory until the server stops. Prefix the key with the name of your plugin to avoid conflicts.
* To keep data permanently, create an [internal flag](flag-api.md#internal-flags).

## Looking up names and UUIDs

Plots only store UUIDs. Use the `UUIDPipeline` to convert between names and UUIDs, including for offline players:

```java
PlotSquared.get().getImpromptuUUIDPipeline().getSingle("Notch", (uuid, throwable) -> {
    if (throwable != null || uuid == null) {
        return; // The lookup failed or timed out
    }
    TaskManager.runTask(() -> {
        // Continue on the main thread
    });
});
```

The same method accepts a UUID to look up a name. The callback can run on any thread.

{% hint style="warning" %}
The variants of `getSingle` that take a timeout block until the result is available. Don't use them on the main thread.
{% endhint %}

## Sending messages

PlotSquared uses captions for messages, which are formatted with [MiniMessage](https://docs.advntr.dev/minimessage/format.html):

```java
// A fixed message
plotPlayer.sendMessage(StaticCaption.of("<gold>Welcome to the plot!"));

// A message with a placeholder
plotPlayer.sendMessage(
        StaticCaption.of("<gray>You are on plot <gold><plot></gold>."),
        TagResolver.resolver("plot", Tag.inserting(Component.text(plot.getId().toString())))
);

// A message from the language file of PlotSquared
plotPlayer.sendMessage(TranslatableCaption.of("errors.not_in_plot"));
```

{% hint style="warning" %}
These methods require you to [relocate Adventure](api-documentation.md#using-methods-with-adventure-types).
{% endhint %}

If you don't relocate Adventure, send messages with the Bukkit player:

```java
((Player) plotPlayer.getPlatformPlayer()).sendMessage("Welcome to the plot!");
```

### Translatable messages

To let server owners edit your messages, register your own caption namespace. Put the default messages into `src/main/resources/lang/messages_en.json`:

```json
{
  "example.welcome": "<gold>Welcome to the plot!",
  "flags.description_allow_trade": "<gray>Set to `true` to allow trading in the plot.</gray>"
}
```

Then load them in your `onEnable` method. The file is created in the folder of your plugin, and messages you add in later versions are added to existing files:

```java
import com.plotsquared.core.PlotSquared;
import com.plotsquared.core.configuration.caption.load.CaptionLoader;
import com.plotsquared.core.configuration.caption.load.DefaultCaptionProvider;
import org.bukkit.plugin.java.JavaPlugin;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Locale;
import java.util.regex.Pattern;

public final class Messages {

    public static final String NAMESPACE = "myplugin";

    public static void load(JavaPlugin plugin) throws IOException {
        Path directory = plugin.getDataFolder().toPath().resolve("lang");
        Files.createDirectories(directory);
        CaptionLoader loader = CaptionLoader.of(
                Locale.ENGLISH,
                CaptionLoader.patternExtractor(Pattern.compile("messages_(.*)\\.json")),
                DefaultCaptionProvider.forClassLoaderFormatString(
                        plugin.getClass().getClassLoader(),
                        "lang/messages_%s.json"
                ),
                NAMESPACE
        );
        PlotSquared.get().registerCaptionMap(
                NAMESPACE,
                loader.loadOrCreateSingle(directory.resolve("messages_en.json"))
        );
    }

}
```

Use the namespace to refer to your messages:

```java
plotPlayer.sendMessage(TranslatableCaption.of("myplugin", "example.welcome"));
```

`TranslatableCaption.of` without a namespace only finds messages from PlotSquared itself.

## Adding placeholders

Placeholders registered with PlotSquared are available as `%plotsquared_<key>%` in the [supported placeholder plugins](../customization/placeholders.md):

```java
PlaceholderRegistry registry = PlotSquared.platform().placeholderRegistry();

// %plotsquared_done_plot_count%
registry.createPlaceholder(
        "done_plot_count",
        player -> String.valueOf(player.getPlots().stream().filter(DoneFlag::isDone).count())
);

// %plotsquared_currentplot_visitors%, empty if the player isn't on a plot
registry.createPlaceholder(
        "currentplot_visitors",
        (player, plot) -> String.valueOf(plot.getPlayersInPlot().size())
);
```

The function must not return `null`. Registering a key that already exists replaces the placeholder.

## Threads

Unless stated otherwise, call the API from the main thread. Callbacks and [events](event-api.md#threads) can run on other threads. `TaskManager` of PlotSquared, or the Bukkit scheduler, gets you back to the main thread:

```java
TaskManager.runTask(() -> {
    // Main thread
});

TaskManager.runTaskLater(() -> {
    // Main thread, one second later
}, TaskTime.seconds(1L));

TaskManager.runTaskAsync(() -> {
    // Never on the main thread
});
```
