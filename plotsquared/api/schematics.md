---
description: Load, paste and save schematics with the PlotSquared API.
---

# Working with schematics

`SchematicHandler` loads, pastes and saves schematics:

```java
SchematicHandler schematicHandler = new PlotAPI().getSchematicHandler();
```

These examples assume that you have [set up the dependency](api-documentation.md#maven-and-gradle-examples) and that PlotSquared is enabled. To set up schematics as a server owner, see [Plotworld Road Schematics](../schematics/road-schematic.md) and [Plot Schematic on Claim](../schematics/schematic-on-claim.md) instead.

## Loading a schematic

There are several sources to load a schematic from:

```java
import com.plotsquared.core.PlotAPI;
import com.plotsquared.core.plot.schematic.Schematic;
import com.plotsquared.core.util.SchematicHandler;
import org.bukkit.plugin.java.JavaPlugin;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;

public final class Schematics {

    // plugins/PlotSquared/schematics/<name>.schem
    public static Schematic byName(String name) throws SchematicHandler.UnsupportedFormatException {
        return new PlotAPI().getSchematicHandler().getSchematic(name);
    }

    // Any other file
    public static Schematic fromFile(File file) throws SchematicHandler.UnsupportedFormatException {
        return new PlotAPI().getSchematicHandler().getSchematic(file);
    }

    // A file in the src/main/resources folder of your plugin
    public static Schematic fromResource(JavaPlugin plugin, String path) throws IOException {
        try (InputStream stream = plugin.getResource(path)) {
            return stream == null ? null : new PlotAPI().getSchematicHandler().getSchematic(stream);
        }
    }

}
```

All of them return `null` if the schematic doesn't exist or can't be read. `getSchematicNames()` returns the file names of all schematics in the folder of PlotSquared.

The blocks are available as a WorldEdit clipboard with `schematic.getClipboard()`, for example to check the dimensions before pasting.

## Pasting a schematic

Loading can take a while, so do it on another thread. This pastes a schematic on top of the plot:

```java
TaskManager.runTaskAsync(() -> {
    Schematic schematic;
    try {
        schematic = schematicHandler.getSchematic("house");
    } catch (SchematicHandler.UnsupportedFormatException e) {
        return; // Not a schematic
    }
    if (schematic == null) {
        return; // Not found
    }
    // The first layer above the plot
    int y = ((ClassicPlotWorld) plot.getArea()).PLOT_HEIGHT + 1;
    schematicHandler.paste(schematic, plot, 0, y, 0, false, plotPlayer, new RunnableVal<>() {
        @Override
        public void run(Boolean success) {
            // The schematic has been pasted, or success is false
        }
    });
});
```

The parameters after the plot are:

| Parameter | Purpose |
|---|---|
| `xOffset`, `zOffset` | The distance from the corner of the plot with the lowest coordinates. |
| `yOffset` | The Y coordinate of the lowest layer, if `autoHeight` is `false`. |
| `autoHeight` | If `true`, the height of the plot and the `world.min_height` of the plot area are added to `yOffset`. As `world.min_height` is usually negative, the schematic ends up below the surface. Use `false` and set the height yourself, as shown above. |
| `actor` | The player who is told about the progress and errors, can be `null`. |
| `whenDone` | Called when the schematic has been pasted, or with `false` if it wasn't. |

Things to keep in mind:

* The schematic replaces all blocks in its area, including with air. Blocks outside of it aren't changed.
* Blocks outside of the plot are skipped. If `paste-mismatches` is disabled in the `settings.yml`, schematics that are too large aren't pasted at all.
* The owner and permissions aren't checked, so check them before you paste.

{% hint style="danger" %}
Pasting a schematic can't be undone.
{% endhint %}

## Saving a plot

`getCompoundTag` reads the blocks of a plot in the background and `save` writes them to a file:

```java
schematicHandler.getCompoundTag(plot).whenComplete((tag, throwable) -> {
    if (throwable != null || tag == null) {
        return; // The plot couldn't be read
    }
    TaskManager.runTaskAsync(() -> {
        // plugins/PlotSquared/schematics/backup.schem
        boolean saved = schematicHandler.save(tag, "schematics/backup.schem");
    });
});
```

The path is relative to the folder of PlotSquared, and an existing file is overwritten. The schematic covers the full height of the plot, and all plots of a merged plot.

To save several plots at once, use `exportAll`:

```java
boolean started = schematicHandler.exportAll(area.getPlots(), null, "%world%-%id%", () -> {
    // All plots have been saved
});
```

This saves them one after another to the `schematics` folder. The name supports the placeholders `%id%`, `%idx%`, `%idy%` and `%world%`. It returns `false` if there are no plots, or another export is still running.

## Changing the schematic of a claimed plot

If [schematics on claim](../schematics/schematic-on-claim.md) are enabled, change which one is used with `PlayerClaimPlotEvent`:

```java
@Subscribe
public void onClaim(PlayerClaimPlotEvent event) {
    if (event.getPlotPlayer().hasPermission("myplugin.premium")) {
        event.setSchematic("premium-house");
    }
}
```

`PlayerAutoPlotEvent` has the same method for `/plot auto`.
