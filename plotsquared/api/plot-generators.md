---
description: Create plot worlds with your own terrain.
---

# Custom plot generators

A plot generator defines what a plot world looks like, and where its plots are. You need one if the [world configuration](../configuration/worlds.md) and [road schematics](../schematics/road-schematic.md) can't do what you want.

It consists of three parts:

| Class | Purpose |
|---|---|
| `IndependentPlotGenerator` | Generates the blocks and biomes of a chunk |
| `PlotArea` | Holds the settings of the world, which are saved in the `worlds.yml` |
| `PlotManager` | Knows where the plots are, and clears, claims and merges them |

You always have to write the generator. For the other two, PlotSquared has classes to build on:

| Plot area | Plot manager | Use it for |
|---|---|---|
| `ClassicPlotWorld` | `ClassicPlotManager` | Square plots with a road and wall. Has all the block and height settings, and supports claiming, merging and components. |
| `SquarePlotWorld` | `SquarePlotManager` | Square plots, but you handle walls, roads and components yourself. |
| `PlotArea` | `PlotManager` | Any other layout. |

This page uses the first option, and creates plots with a checkerboard floor.

{% hint style="info" %}
`HybridPlotWorld` and `HybridPlotManager` belong to the default generator. Road schematics and `/plot regenallroads` only work with them.
{% endhint %}

## The plot area

`ClassicPlotWorld` only needs to know its manager:

```java
import com.plotsquared.core.PlotSquared;
import com.plotsquared.core.configuration.ConfigurationSection;
import com.plotsquared.core.generator.ClassicPlotWorld;
import com.plotsquared.core.generator.IndependentPlotGenerator;
import com.plotsquared.core.plot.PlotId;
import com.plotsquared.core.plot.PlotManager;

public class CheckerboardPlotArea extends ClassicPlotWorld {

    public CheckerboardPlotArea(String world, String id, IndependentPlotGenerator generator, PlotId min, PlotId max) {
        super(
                world, id, generator, min, max,
                PlotSquared.get().getWorldConfiguration(),
                PlotSquared.platform().globalBlockQueue()
        );
    }

    @Override
    protected PlotManager createManager() {
        return new CheckerboardPlotManager(this);
    }

    @Override
    public void saveConfiguration(ConfigurationSection config) {
        super.saveConfiguration(config);
        config.set("generator.plugin", "MyPlugin"); // The name of your plugin
    }

}
```

`createManager` is called by the parent constructor, so fields of your class aren't initialized at this point.

{% hint style="warning" %}
PlotSquared doesn't save which generator a world uses on its own. Without `generator.plugin` in the `worlds.yml`, the world is loaded with the default generator after a restart.
{% endhint %}

## The plot manager

`ClassicPlotManager` handles everything except for clearing plots, which has to be overridden to restore your terrain:

```java
import com.plotsquared.core.PlotSquared;
import com.plotsquared.core.generator.ClassicPlotManager;
import com.plotsquared.core.generator.ClassicPlotWorld;
import com.plotsquared.core.location.Location;
import com.plotsquared.core.player.PlotPlayer;
import com.plotsquared.core.plot.Plot;
import com.plotsquared.core.queue.QueueCoordinator;
import com.sk89q.worldedit.world.block.BlockTypes;

public class CheckerboardPlotManager extends ClassicPlotManager {

    private final ClassicPlotWorld area;

    public CheckerboardPlotManager(ClassicPlotWorld area) {
        super(area, PlotSquared.platform().regionManager());
        this.area = area;
    }

    @Override
    public boolean clearPlot(Plot plot, Runnable whenDone, PlotPlayer<?> actor, QueueCoordinator queue) {
        boolean enqueue = queue == null;
        if (enqueue) {
            queue = area.getQueue();
        }
        if (whenDone != null) {
            queue.setCompleteTask(whenDone);
        }

        Location min = plot.getBottomAbs();
        Location max = plot.getExtendedTopAbs();
        int minY = area.getMinGenHeight();
        queue.setCuboid(min.withY(minY), max.withY(minY), BlockTypes.BEDROCK.getDefaultState());
        queue.setCuboid(min.withY(minY + 1), max.withY(area.PLOT_HEIGHT - 1), area.MAIN_BLOCK.toPattern());
        for (int x = min.getX(); x <= max.getX(); x++) {
            for (int z = min.getZ(); z <= max.getZ(); z++) {
                queue.setBlock(x, area.PLOT_HEIGHT, z, CheckerboardGenerator.floorAt(x, z));
            }
        }
        queue.setCuboid(
                min.withY(area.PLOT_HEIGHT + 1), max.withY(area.getMaxGenHeight()),
                BlockTypes.AIR.getDefaultState()
        );
        queue.setBiomeCuboid(min, max, area.getPlotBiome());

        return !enqueue || queue.enqueue();
    }

}
```

A `QueueCoordinator` collects changes and applies them over several ticks. If you get one as a parameter, the caller enqueues it. Always pass `whenDone` on, otherwise the plot is never unlocked for other commands.

## The generator

`generateChunk` is called for every new chunk:

```java
import com.plotsquared.core.generator.ClassicPlotWorld;
import com.plotsquared.core.generator.IndependentPlotGenerator;
import com.plotsquared.core.location.Location;
import com.plotsquared.core.plot.PlotArea;
import com.plotsquared.core.plot.PlotId;
import com.plotsquared.core.plot.PlotManager;
import com.plotsquared.core.queue.ZeroedDelegateScopedQueueCoordinator;
import com.sk89q.worldedit.world.biome.BiomeType;
import com.sk89q.worldedit.world.block.BlockState;
import com.sk89q.worldedit.world.block.BlockTypes;

public class CheckerboardGenerator extends IndependentPlotGenerator {

    static BlockState floorAt(int worldX, int worldZ) {
        boolean even = ((worldX + worldZ) & 1) == 0;
        return (even ? BlockTypes.WHITE_CONCRETE : BlockTypes.BLACK_CONCRETE).getDefaultState();
    }

    @Override
    public String getName() {
        return "MyPlugin"; // The name of your plugin
    }

    @Override
    public void generateChunk(ZeroedDelegateScopedQueueCoordinator result, PlotArea settings, boolean biomes) {
        ClassicPlotWorld area = (ClassicPlotWorld) settings;
        PlotManager manager = area.getPlotManager();
        Location min = result.getMin();
        int minY = area.getMinGenHeight();

        for (int x = 0; x < 16; x++) {
            for (int z = 0; z < 16; z++) {
                int worldX = min.getX() + x;
                int worldZ = min.getZ() + z;

                result.setBlock(x, minY, z, BlockTypes.BEDROCK.getDefaultState());
                if (manager.getPlotIdAbs(worldX, 0, worldZ) != null) {
                    // Plot
                    for (int y = minY + 1; y < area.PLOT_HEIGHT; y++) {
                        result.setBlock(x, y, z, area.MAIN_BLOCK.toPattern());
                    }
                    result.setBlock(x, area.PLOT_HEIGHT, z, floorAt(worldX, worldZ));
                } else if (isWall(manager, worldX, worldZ)) {
                    for (int y = minY + 1; y <= area.WALL_HEIGHT; y++) {
                        result.setBlock(x, y, z, area.WALL_FILLING.toPattern());
                    }
                    result.setBlock(x, area.WALL_HEIGHT + 1, z, area.WALL_BLOCK.toPattern());
                } else {
                    // Road
                    for (int y = minY + 1; y <= area.ROAD_HEIGHT; y++) {
                        result.setBlock(x, y, z, area.ROAD_BLOCK.toPattern());
                    }
                }
            }
        }
    }

    // The wall surrounds the plot, so one of the blocks next to it is part of a plot
    private boolean isWall(PlotManager manager, int worldX, int worldZ) {
        for (int x = -1; x <= 1; x++) {
            for (int z = -1; z <= 1; z++) {
                if (manager.getPlotIdAbs(worldX + x, 0, worldZ + z) != null) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override
    public PlotArea getNewPlotArea(String world, String id, PlotId min, PlotId max) {
        return new CheckerboardPlotArea(world, id, this, min, max);
    }

    @Override
    public void initialize(PlotArea area) {
        // Called after the plot area has been loaded
    }

    @Override
    public BiomeType getBiome(PlotArea settings, int x, int y, int z) {
        return settings.getPlotBiome();
    }

}
```

Keep in mind that:

* `x` and `z` of `result` are relative to the chunk, from 0 to 15, while `y` is the actual height. Use `result.getMin()` to get the position in the world.
* Chunks are generated on several threads at the same time, so don't store anything about the current chunk in a field, and don't access the Bukkit world.
* The result should only depend on the position and settings, and match what `clearPlot` restores.
* You can ignore `biomes`, the biome is taken from `getBiome`.

Override `populateChunk` to place blocks with additional data, such as signs or chests with items, and entities. It's called after `generateChunk` and uses the same coordinates.

## Registering the generator

Return your generator from `getDefaultWorldGenerator` in your plugin:

```java
import org.bukkit.generator.ChunkGenerator;
import org.bukkit.plugin.java.JavaPlugin;

public class MyGeneratorPlugin extends JavaPlugin {

    @Override
    public ChunkGenerator getDefaultWorldGenerator(String worldName, String id) {
        return (ChunkGenerator) new CheckerboardGenerator().specify(worldName);
    }

}
```

Then add this to your `plugin.yml`:

```yaml
load: STARTUP
depend: [ PlotSquared ]
```

`load: STARTUP` is required to use your generator for the main world of the server, because that one is created before other plugins are enabled.

## Creating a world

Your generator is now available in `/plot setup` under the name of your plugin. The settings it asks for are the ones returned by `getSettingNodes()` of the plot area.

To create a world in your code instead, run this on the main thread once the server has started:

```java
String world = "checkerboard";
PlotArea defaults = new CheckerboardGenerator().getNewPlotArea(world, null, null, null);

PlotAreaBuilder builder = PlotAreaBuilder.newBuilder()
        .worldName(world)
        .generatorName("MyPlugin")
        .plotManager("MyPlugin")
        .plotAreaType(PlotAreaType.NORMAL)
        .terrainType(PlotAreaTerrainType.NONE)
        .settingsNodesWrapper(new SettingsNodesWrapper(defaults.getSettingNodes(), null));
PlotSquared.platform().setupUtils().setupWorld(builder);
```

This saves the default settings to the `worlds.yml`, adds the generator to the `bukkit.yml` and creates the world, so it's loaded again after a restart.

## Adding your own settings

Override these methods in your plot area to add an option to the `worlds.yml`:

```java
private BlockBucket accentBlock = new BlockBucket(BlockTypes.BLACK_CONCRETE);

@Override
public ConfigurationNode[] getSettingNodes() {
    ConfigurationNode[] parent = super.getSettingNodes();
    ConfigurationNode[] nodes = Arrays.copyOf(parent, parent.length + 1);
    nodes[parent.length] = new ConfigurationNode(
            "plot.accent",
            this.accentBlock,
            StaticCaption.of("<gray>Second block of the checkerboard"),
            ConfigurationUtil.BLOCK_BUCKET
    );
    return nodes;
}

@Override
public void loadConfiguration(ConfigurationSection config) {
    super.loadConfiguration(config);
    this.accentBlock = new BlockBucket(config.getString("plot.accent"));
}

public BlockBucket getAccentBlock() {
    return this.accentBlock;
}
```

Use `((CheckerboardPlotArea) settings).getAccentBlock().toPattern()` to place the block in your generator, and do the same in your plot manager. The default value is saved if the option is missing. `ConfigurationSection` is the one from `com.plotsquared.core.configuration`, not from Bukkit.
