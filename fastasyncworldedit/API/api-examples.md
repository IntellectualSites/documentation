---
description: Code examples for what FAWE adds to the WorldEdit API.
---

# API Examples

These examples show what FAWE adds to the API of WorldEdit. They assume that you have [set up the dependency](api-usage.md#maven-and-gradle-examples) and that FAWE is enabled. For everything that works the same in both, see the [WorldEdit API documentation](https://worldedit.enginehub.org/en/latest/api/index.html).

Classes in `com.sk89q.worldedit` also exist in WorldEdit, classes in `com.fastasyncworldedit` only in FAWE. If your plugin uses the latter, it does not work with WorldEdit alone.

## Editing blocks asynchronously

Run edits outside the main thread. FAWE then places the chunks in parallel, and the server keeps ticking:

```java
World world = BukkitAdapter.adapt(player.getWorld());
Region region = new CuboidRegion(world, BlockVector3.at(0, 64, 0), BlockVector3.at(99, 163, 99));

TaskManager.taskManager().async(() -> {
    try (EditSession editSession = WorldEdit.getInstance().newEditSession(world)) {
        editSession.setBlocks(region, BlockTypes.STONE.getDefaultState());
    }
    // The blocks are placed once the EditSession is closed
});
```

{% hint style="warning" %}
Most of the Bukkit API can only be used on the main thread. Get everything you need from it, such as the location of a player, before you start the edit.
{% endhint %}

To go back to the main thread, use one of these methods:

```java
// Runs on the main thread, doesn't wait for it
TaskManager.taskManager().task(() -> Bukkit.broadcast(Component.text("Done")));

// Runs on the main thread and waits for the result
int players = TaskManager.taskManager().sync(() -> Bukkit.getOnlinePlayers().size());
```

### Queueing edits of a player

`queueAction` runs a task asynchronously, but only after the previous ones of the same player are finished. The commands of FAWE work the same way:

```java
Actor actor = BukkitAdapter.adapt(player);

actor.queueAction(() -> {
    // Edit the world
});

// Returns false and does nothing if the player already has an edit running
boolean started = actor.runAsyncIfFree(() -> {
    // Edit the world
});
```

### Working safely with threads

A typical edit collects its input on the main thread, edits asynchronously, and returns to the main thread for the result:

```java
// Main thread: read everything you need from Bukkit
UUID playerId = player.getUniqueId();
World world = BukkitAdapter.adapt(player.getWorld());
LocalSession session = WorldEdit.getInstance().getSessionManager().get(BukkitAdapter.adapt(player));
Region region;
try {
    // The player can change the selection during the edit, so use a copy
    region = session.getSelection(world).clone();
} catch (IncompleteRegionException e) {
    player.sendMessage("Select a region first");
    return;
}

Bukkit.getScheduler().runTaskAsynchronously(plugin, () -> {
    String message;
    try (EditSession editSession = WorldEdit.getInstance().newEditSession(world)) {
        editSession.setBlocks(region, BlockTypes.STONE.getDefaultState());
        message = "Done";
    } catch (FaweException e) {
        // For example, a limit was reached or another plugin cancelled the edit
        message = "The edit was stopped: " + e.getMessage();
    }

    // Main thread: the player may have left in the meantime
    String result = message;
    Bukkit.getScheduler().runTask(plugin, () -> {
        Player online = Bukkit.getPlayer(playerId);
        if (online != null) {
            online.sendMessage(result);
        }
    });
});
```

* **Do not wait for an edit on the main thread**, e.g. with `Future#get` or `CompletableFuture#join`. The server freezes until the edit is finished, and forever if the edit itself needs the main thread, e.g. for `TaskManager#sync`.
* **Read and change blocks with the `EditSession`**, not with `org.bukkit.World` or `org.bukkit.block.Block`, while you are not on the main thread.
* **Use a new `EditSession` for each task.** Do not share one between threads, and do not use it again after closing it, except to undo it.
* **Do not edit the same blocks in several tasks at once**, because the order is not defined. Do it in one task, or use `queueAction` for the edits of a player.
* **Tasks of the `TaskManager` belong to FAWE.** They are not cancelled if your plugin is disabled. Use the Bukkit scheduler with your own plugin, as above, if they should be.

## Configuring an EditSession

`newEditSessionBuilder` has more options in FAWE:

```java
try (EditSession editSession = WorldEdit.getInstance().newEditSessionBuilder()
        .world(world)
        .fastMode(true)
        .changeSetNull()
        .limitUnlimited()
        .allowedRegionsEverywhere()
        .checkMemory(false)
        .build()) {
    editSession.setBlocks(region, BlockTypes.STONE.getDefaultState());
}
```

| Method | Description |
|--------|-------------|
| `actor(actor)` | The player or console that makes the edit. Their limits, region restrictions and fast mode are used, unless you set them yourself |
| `fastMode(true)` | Skips the history and side effects such as block updates |
| `changeSetNull()` | Does not record a history, the edit can't be undone |
| `changeSet(disk, uuid)` | Records the history on the disk or in the memory. Call it after `world` |
| `command(command)` | The command that is shown for the edit in the history. Requires `use-disk` and `use-database` |
| `limit(limit)`, `limitUnlimited()` | The [limits](#limiting-an-edit) of the edit |
| `allowedRegions(regions)`, `allowedRegionsEverywhere()` | The [regions](#restricting-an-edit-to-regions) that can be edited |
| `checkMemory(false)` | Does not cancel the edit if the server is low on memory |
| `setSideEffectSet(sideEffectSet)` | The side effects to apply, such as lighting or block updates |
| `relightMode(mode)` | Which blocks are relighted: `NONE`, `OPTIMAL` or `ALL` |

Without an actor, an edit has no limits and no region restrictions.

### Limiting an edit

```java
FaweLimit limit = new FaweLimit();
limit.set(FaweLimit.MAX);
limit.MAX_CHANGES.set(100_000);

try (EditSession editSession = WorldEdit.getInstance().newEditSessionBuilder()
        .world(world)
        .limit(limit)
        .build()) {
    editSession.setBlocks(region, BlockTypes.STONE.getDefaultState());
} catch (FaweException e) {
    if (e.getType() == FaweException.Type.MAX_CHANGES) {
        // The edit has been stopped
    }
}
```

To start with the limits of a player instead, use `limit.set(actor.getLimit())`.

{% hint style="danger" %}
Do not change the counters, such as `MAX_CHANGES`, of `FaweLimit.MAX` or of a limit created with `copy()`. A copy shares its counters with the original, so you would limit every other edit on the server as well.
{% endhint %}

### Restricting an edit to regions

```java
try (EditSession editSession = WorldEdit.getInstance().newEditSessionBuilder()
        .world(world)
        .allowedRegions(new Region[]{allowedRegion})
        .build()) {
    // Blocks outside of allowedRegion are not changed
    editSession.setBlocks(region, BlockTypes.STONE.getDefaultState());
}
```

To see where a player can edit, use `FaweAPI.getRegions(player)`. It takes a WorldEdit player, and returns an empty array if they can't edit anywhere.

## Schematics

Loading a schematic and pasting it. The format is detected from the file:

```java
ClipboardFormat format = ClipboardFormats.findByFile(file);
if (format == null) {
    throw new IOException("Unknown schematic format");
}

try (Clipboard clipboard = format.load(file);
     EditSession editSession = WorldEdit.getInstance().newEditSession(world)) {
    Operation operation = new ClipboardHolder(clipboard)
            .createPaste(editSession)
            .to(BlockVector3.at(0, 64, 0))
            .ignoreAirBlocks(true)
            .build();
    Operations.complete(operation);
}
```

`Clipboard#paste` is a shorter way to do this. It creates the `EditSession` for you, without limits and region restrictions:

```java
// World, position, record a history, paste air, transform
try (Clipboard clipboard = format.load(file);
     EditSession editSession = clipboard.paste(world, to, true, false, new AffineTransform().rotateY(90))) {
    // The blocks are already placed
}
```

Copying a region and saving it. `FAST_V3` is the format that `/schematic save` uses by default:

```java
try (Clipboard clipboard = new BlockArrayClipboard(region)) {
    clipboard.setOrigin(region.getMinimumPoint());

    try (EditSession editSession = WorldEdit.getInstance().newEditSession(world)) {
        ForwardExtentCopy copy = new ForwardExtentCopy(editSession, region, clipboard, region.getMinimumPoint());
        Operations.complete(copy);
    }
    clipboard.flush();

    try (ClipboardWriter writer = BuiltInClipboardFormat.FAST_V3.getWriter(Files.newOutputStream(file.toPath()))) {
        writer.write(clipboard);
    }
}
```

{% hint style="info" %}
FAWE can keep clipboards on the disk instead of in the memory. Always close them, and call `flush()` before you read what you have written to one.
{% endhint %}

## Undoing an edit

Keep the `EditSession` and undo it with a new one. This needs a history, so it does not work with `fastMode(true)` or `changeSetNull()`, or for edits without an actor if `enable-for-console` is disabled in the `config.yml`:

```java
EditSession edit = WorldEdit.getInstance().newEditSession(world);
try (edit) {
    edit.setBlocks(region, BlockTypes.STONE.getDefaultState());
}

try (EditSession undo = WorldEdit.getInstance().newEditSession(world)) {
    edit.undo(undo);
}
```

If the player should be able to use `/undo`, add the edit to their session:

```java
LocalSession session = WorldEdit.getInstance().getSessionManager().get(actor);

EditSession edit = WorldEdit.getInstance().newEditSessionBuilder()
        .world(world)
        .actor(actor)
        .build();
try (edit) {
    edit.setBlocks(region, BlockTypes.STONE.getDefaultState());
}
session.remember(edit);
```

### Rolling back older edits

This is what [`//history rollback`](../main-commands-and-permissions.md#history-commands) does. It requires the settings `use-disk` and `use-database`. The example undoes all edits that a player made in a region during the last hour, starting with the newest:

```java
RollbackDatabase database = DBHandler.dbHandler().getDatabase(world);
long since = System.currentTimeMillis() - TimeUnit.HOURS.toMillis(1);

// Player, time, first corner, second corner, delete, oldest first
for (Supplier<RollbackOptimizedHistory> supplier : database.getEdits(
        uuid, since, region.getMinimumPoint(), region.getMaximumPoint(), false, false
)) {
    RollbackOptimizedHistory history = supplier.get();
    history.undo(actor);
}
```

The complete edits are undone, even if only a part of them is inside the region.

## Reading and changing many blocks

A `Filter` visits the blocks of a region, with several chunks at the same time. This is faster than looping over the region and calling `getBlock` and `setBlock`:

```java
LongAdder changed = new LongAdder();

try (EditSession editSession = WorldEdit.getInstance().newEditSession(world)) {
    editSession.apply(region, new Filter() {
        @Override
        public void applyBlock(FilterBlock block) {
            if (block.getBlock().getBlockType() == BlockTypes.STONE && block.y() % 2 == 0) {
                block.setBlock(BlockTypes.DIRT.getDefaultState());
                changed.increment();
            }
        }
    }, true);
}
```

{% hint style="warning" %}
`applyBlock` is called by several threads. Use thread-safe classes, such as `LongAdder`, and do not keep a reference to the `FilterBlock`, because it is reused.
{% endhint %}

If a filter collects a result, extend `ForkedFilter`. Every thread gets its own instance, and they are joined at the end:

```java
public class HighestBlockFilter extends ForkedFilter<HighestBlockFilter> {

    private final BlockType type;
    private int highest = Integer.MIN_VALUE;

    public HighestBlockFilter(BlockType type) {
        this(null, type);
    }

    private HighestBlockFilter(HighestBlockFilter root, BlockType type) {
        super(root);
        this.type = type;
    }

    @Override
    public HighestBlockFilter init() {
        return new HighestBlockFilter(this, type);
    }

    @Override
    public void applyBlock(FilterBlock block) {
        if (block.y() > highest && block.getBlock().getBlockType() == type) {
            highest = block.y();
        }
    }

    @Override
    public void join(HighestBlockFilter other) {
        highest = Math.max(highest, other.highest);
    }

    public int getHighest() {
        return highest;
    }

}
```

```java
int highest = editSession.apply(region, new HighestBlockFilter(BlockTypes.DIRT), true).getHighest();
```

## Processing chunks

An `IBatchProcessor` gets each chunk before it is written to the world, and can change what is placed. This one keeps all blocks of a certain type:

```java
public class KeepBlocksProcessor implements IBatchProcessor {

    // Blocks that the edit does not change
    private static final char UNCHANGED = BlockTypesCache.ReservedIDs.__RESERVED__;

    private final BlockType type;

    public KeepBlocksProcessor(BlockType type) {
        this.type = type;
    }

    // get contains the existing blocks, set the ones that will be placed
    @Override
    public IChunkSet processSet(IChunk chunk, IChunkGet get, IChunkSet set) {
        for (int layer = set.getMinSectionPosition(); layer <= set.getMaxSectionPosition(); layer++) {
            if (!set.hasSection(layer) || !get.hasSection(layer)) {
                continue;
            }
            char[] placed = set.load(layer);
            char[] existing = get.load(layer);
            for (int i = 0; i < placed.length; i++) {
                if (placed[i] != UNCHANGED && BlockTypesCache.states[existing[i]].getBlockType() == type) {
                    placed[i] = UNCHANGED;
                }
            }
            set.setBlocks(layer, placed);
        }
        return set;
    }

    // Used if the limit fast-placement is disabled, which this example does not support
    @Override
    public Extent construct(Extent child) {
        return child;
    }

    // Processors that remove blocks from the edit run before the history is recorded
    @Override
    public ProcessorScope getScope() {
        return ProcessorScope.REMOVING_BLOCKS;
    }

}
```

Add it to an `EditSession` before you change blocks:

```java
editSession.addProcessor(new KeepBlocksProcessor(BlockTypes.BEDROCK));
editSession.setBlocks(region, BlockTypes.STONE.getDefaultState());
```

## Listening to edits

FAWE uses the event bus of WorldEdit, not the one of Bukkit. Register your listener with `WorldEdit.getInstance().getEventBus().register(listener)`:

```java
public class EditListener {

    @Subscribe
    public void onEdit(EditSessionEvent event) {
        // The event is called for several stages of the same edit
        if (event.getStage() != EditSession.Stage.BEFORE_CHANGE || event.getWorld() == null) {
            return;
        }
        if (event.getWorld().getName().equals("lobby")) {
            event.setCancelled(true);
            return;
        }
        // Add a processor to the edits of all players and plugins
        event.getExtent().addProcessor(new KeepBlocksProcessor(BlockTypes.BEDROCK));
    }

    // Called before a player pastes their clipboard with a command
    @Subscribe
    public void onPaste(PasteEvent event) {
        if (event.getClipboard().getRegion().getVolume() > 1_000_000) {
            event.setCancelled(true);
        }
    }

}
```

{% hint style="info" %}
In WorldEdit, plugins wrap the extent with `event.setExtent(...)` to log or restrict edits. FAWE ignores such extents, unless their class is listed in `allowed-plugins` in the `config.yml`, because they slow down edits a lot. Use a processor instead.
{% endhint %}

## Adding region restrictions

If your plugin protects regions, you can let FAWE restrict edits to them. The restrictions only apply if `region-restrictions` is enabled in the `config.yml`:

```java
public class TerritoryManager extends FaweMaskManager {

    private final Region territory;

    public TerritoryManager(Region territory) {
        // Players need the permission fawe.territory
        super("territory");
        this.territory = territory;
    }

    // Return the region the player can edit, or null if there is none
    @Override
    public FaweMask getMask(Player player, MaskType type, boolean isWhitelist) {
        if (!isWhitelist || !isInside(player)) {
            return null;
        }
        return new FaweMask(territory) {
            // The mask is reused for the next edits as long as this returns true
            @Override
            public boolean isValid(Player player, MaskType type) {
                return isInside(player);
            }
        };
    }

    private boolean isInside(Player player) {
        return territory.contains(player.getLocation().toVector().toBlockPoint());
    }

}
```

```java
FaweAPI.addMaskManager(new TerritoryManager(territory));
```

`Player` is the WorldEdit player, `com.sk89q.worldedit.entity.Player`. Check in `getMask` and `isValid` whether the player is allowed to edit your region. `type` tells you whether members (`MEMBER`) or only owners (`OWNER`) can edit.

## Adding patterns and masks

A `RichParser` handles the `#name[argument][argument]` syntax for you, including nested patterns and the tab completion. This pattern alternates between two others, e.g. `//set #checker[stone][dirt]`:

```java
public class CheckerPattern extends AbstractPattern {

    private final Pattern first;
    private final Pattern second;

    public CheckerPattern(Pattern first, Pattern second) {
        this.first = first;
        this.second = second;
    }

    @Override
    public BaseBlock applyBlock(BlockVector3 position) {
        boolean even = ((position.x() + position.y() + position.z()) & 1) == 0;
        return even ? first.applyBlock(position) : second.applyBlock(position);
    }

    // Creates a copy for another thread
    @Override
    public Pattern fork() {
        return new CheckerPattern(first.fork(), second.fork());
    }

}
```

```java
public class CheckerPatternParser extends RichParser<Pattern> {

    public CheckerPatternParser(WorldEdit worldEdit) {
        super(worldEdit, "#checker");
    }

    @Override
    protected Stream<String> getSuggestions(String argumentInput, int index, ParserContext context) {
        if (index > 1) {
            return Stream.empty();
        }
        return worldEdit.getPatternFactory().getSuggestions(argumentInput, context).stream();
    }

    @Override
    protected Pattern parseFromInput(String[] arguments, ParserContext context) throws InputParseException {
        if (arguments.length != 2) {
            throw new InputParseException(TextComponent.of("Usage: #checker[pattern][pattern]"));
        }
        Pattern first = worldEdit.getPatternFactory().parseFromInput(arguments[0], context);
        Pattern second = worldEdit.getPatternFactory().parseFromInput(arguments[1], context);
        return new CheckerPattern(first, second);
    }

}
```

Register it when your plugin is enabled:

```java
WorldEdit worldEdit = WorldEdit.getInstance();
worldEdit.getPatternFactory().register(new CheckerPatternParser(worldEdit));
```

Masks work the same way with `RichParser<Mask>` and `getMaskFactory()`. They have to implement `copy()` instead of `fork()`.

## Lighting

Edits fix the lighting themselves, depending on the `lighting` settings. To fix it in a region without an edit, use:

```java
int chunks = FaweAPI.fixLighting(world, region, null, RelightMode.ALL);
```

## Regenerating with another biome

```java
RegenOptions options = RegenOptions.builder()
        .seed(42L) // Leave this out to use the seed of the world
        .biomeType(BiomeTypes.DESERT)
        .regenBiomes(true)
        .build();

try (EditSession editSession = WorldEdit.getInstance().newEditSession(world)) {
    world.regenerate(region, editSession, options);
}
```
