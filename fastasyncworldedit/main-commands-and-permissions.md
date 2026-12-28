---
description: All commands that FAWE adds or changes, with their permissions.
---

# Commands and Permissions

FAWE includes the commands of WorldEdit, and most of them work the same way. They are documented by WorldEdit:

* [List of all WorldEdit commands](https://worldedit.enginehub.org/en/latest/commands/) with their permissions
* [WorldEdit usage guide](https://worldedit.enginehub.org/en/latest/usage/) with explanations and examples

This page lists [the commands from WorldEdit](#commands-from-worldedit) and explains what FAWE adds or changes.

{% hint style="info" %}
`<...>` is a required argument, `[...]` is an optional one. `/fawe` and `/fastasyncworldedit` can be used in place of `/worldedit` and `/we`.
{% endhint %}

## Commands From WorldEdit

These commands are part of WorldEdit and also available in FAWE. Aliases are in parentheses. Follow the link of a category for their description, options and permissions. Commands marked with \* are [changed in FAWE](#changed-worldedit-commands).

| Category | Commands |
|----------|----------|
| [General](https://worldedit.enginehub.org/en/latest/commands/#general-commands) | `/worldedit` (`/we`), `/worldedit help`, `/worldedit version` (`/worldedit ver`), `/worldedit trace`\*, `/worldedit reload`\*, `/worldedit cui`\*, `/worldedit tz`\*, `/undo`\* (`//undo`), `/redo`\* (`//redo`), `/clearhistory` (`//clearhistory`), `//limit`, `//timeout`, `//fast`\*, `//perf`, `//reorder`, `//drawsel`, `//world`, `//watchdog`, `/gmask` (`//gmask`), `/toggleplace`\* (`//toggleplace`), `/searchitem` (`//searchitem`, `//l`, `//search`), `//registry` |
| [Navigation](https://worldedit.enginehub.org/en/latest/commands/#navigation-commands) | `/unstuck` (`/!`), `/ascend` (`/asc`), `/descend` (`/desc`), `/ceil`, `/thru`, `/jumpto`\* (`/j`), `/up` |
| [Selection](https://worldedit.enginehub.org/en/latest/commands/#selection-commands) | `//pos1`\*, `//pos2`\*, `//hpos1`, `//hpos2`, `//chunk`, `//wand`, `/toggleeditwand`, `//contract`, `//shift`, `//outset`, `//inset`, `//trim`, `//size`\*, `//count`, `//distr`\*, `//sel`\* (`/;`, `//desel`, `//deselect`), `//expand`, `//expand vert` |
| [Region](https://worldedit.enginehub.org/en/latest/commands/#region-commands) | `//set`, `//line`\*, `//curve`, `//replace` (`//re`, `//rep`), `//overlay`, `//center` (`//middle`), `//naturalize`, `//walls`, `//faces` (`//outline`), `//smooth`\*, `//snowsmooth`, `//move`\*, `//stack`, `//regen`\*, `//deform`\*, `//hollow`\*, `//forest`, `//flora` |
| [Generation](https://worldedit.enginehub.org/en/latest/commands/#generation-commands) | `//hcyl`\*, `//cyl`\*, `//cone`\*, `//hsphere`, `//sphere`\*, `/forestgen`, `/pumpkins`\*, `//feature`, `//structure`, `//hpyramid`, `//pyramid`\*, `//generate`\* (`//gen`, `//g`), `//generatebiome` (`//genbiome`, `//gb`) |
| [Schematic and Clipboard](https://worldedit.enginehub.org/en/latest/commands/#schematic-and-clipboard-commands) | `/schematic` (`/schem`, `//schematic`, `//schem`), `/schematic list`\* (`/schematic all`, `/schematic ls`), `/schematic formats` (`/schematic listformats`, `/schematic f`), `/schematic load`\*, `/schematic delete`\* (`/schematic d`), `/schematic save`\*, `/schematic share`\*, `//copy`\*, `//cut`\*, `//paste`\*, `//rotate`\*, `//flip`\* (`//mirror`), `/clearclipboard`\* |
| [Tool](https://worldedit.enginehub.org/en/latest/commands/#tool-commands) | `/tool`, `/tool cycler`, `/tool repl`, `/tool farwand`, `/tool floodfill` (`/tool flood`), `/tool deltree`, `/tool stacker`, `/tool selwand`, `/tool tree`, `/tool none`\* (`/tool unbind`), `/tool info`, `/tool lrbuild`, `/tool navwand`, `/none`\*, `/selwand` (`//selwand`), `/navwand` (`//navwand`), `/info`, `/tree`, `/repl`, `/cycler`, `/floodfill` (`/flood`), `/deltree`, `/farwand`, `/lrbuild` (`//lrbuild`), `//` (`/,`), `/mask`\*, `/material`\* (`//material`), `/range`, `/size`, `/tracemask` |
| [Super Pickaxe](https://worldedit.enginehub.org/en/latest/commands/#super-pickaxe-commands) | `/superpickaxe` (`/pickaxe`, `/sp`), `/superpickaxe single`, `/superpickaxe area`, `/superpickaxe recursive` (`/superpickaxe recur`) |
| [Brush](https://worldedit.enginehub.org/en/latest/commands/#brush-commands) | `/brush` (`/br`, `//brush`, `//br`), `/brush forest`, `/brush splatter`\*, `/brush butcher` (`/brush kill`), `/brush paint`, `/brush none`\* (`/brush unbind`), `/brush clipboard`\*, `/brush snowsmooth`\*, `/brush gravity`\* (`/brush grav`), `/brush extinguish` (`/brush ex`), `/brush feature`, `/brush sphere`\* (`/brush s`), `/brush raise`, `/brush smooth`, `/brush cylinder`\* (`/brush cyl`, `/brush c`), `/brush set`, `/brush apply`, `/brush deform`, `/brush lower`, `/brush erode`\*, `/brush dilate`, `/brush snow`, `/brush biome`, `/brush morph` |
| [Biome](https://worldedit.enginehub.org/en/latest/commands/#biome-commands) | `/biomelist` (`/biomels`), `/biomeinfo`, `//setbiome` |
| [Chunk](https://worldedit.enginehub.org/en/latest/commands/#chunk-commands) | `/chunkinfo`, `/listchunks`, `/delchunks` |
| [Snapshot](https://worldedit.enginehub.org/en/latest/commands/#snapshot-commands) | `/restore`\* (`//restore`), `/snapshot` (`/snap`), `/snapshot before`, `/snapshot use`, `/snapshot sel`, `/snapshot after`, `/snapshot list` |
| [Scripting](https://worldedit.enginehub.org/en/latest/commands/#scripting-commands) | `/cs`, `/.s` |
| [Utility](https://worldedit.enginehub.org/en/latest/commands/#utility-commands) | `//fill`\*, `//fillr`\*, `//drain`\*, `/fixlava` (`//fixlava`), `/fixwater` (`//fixwater`), `/removeabove`\* (`//removeabove`), `/removebelow`\* (`//removebelow`), `/removenear` (`//removenear`), `/replacenear` (`//replacenear`), `/snow` (`//snow`), `/thaw` (`//thaw`), `/green` (`//green`), `/extinguish` (`//ex`, `//ext`, `//extinguish`, `/ex`, `/ext`), `/butcher`\*, `/remove` (`/rem`, `/rement`), `//calculate` (`//calc`, `//eval`, `//evaluate`, `//solve`), `//help` |

## General Commands

#### //confirm

*Perm*: `fawe.confirm`  
*Desc*: Confirm a command. FAWE asks for a confirmation if an edit is [very large](#behavior).

#### //cancel

*Perm*: `fawe.cancel`  
*Desc*: Cancel your running edits

#### //wea

*Perm*: `fawe.admin`  
*Desc*: Toggle your bypass for [region restrictions](permission/permissions.md#region-permissions)  
Aliases: `//worldeditanywhere`

#### //wer

*Perm*: `fawe.worldeditregion`  
*Desc*: Select the region you are allowed to edit  
Aliases: `//worldeditregion`, `//select`

#### //gsmask [mask]

*Perm*: `worldedit.global-mask`, `worldedit.mask.global`  
*Desc*: Set the global [source mask](advanced-features/masks.md#source-masks). Run it without a mask to remove the current one.

#### //gtransform [transform]

*Perm*: `worldedit.global-transform`, `worldedit.transform.global`  
*Desc*: Set the global [transform](advanced-features/transforms.md). Run it without a transform to remove the current one.

#### //gtexture [arguments]

*Perm*: `worldedit.global-texture`  
*Desc*: Set the global texture settings, which are used to pick blocks by color. Run it without arguments to reset them.

#### //tips

*Perm*: `fawe.tips`  
*Desc*: Toggle FAWE tips

#### /fawe debugpaste

*Perm*: `worldedit.report`, `worldedit.debugpaste`  
*Desc*: Upload the latest server log and the FAWE configuration to https://athion.net/ISPaster/paste. Include the link when you ask for support or report a bug. This replaces `/worldedit report`.

{% hint style="success" %}
Reproduce the problem on a test server and create the paste there. This keeps the data of your players out of it, and rules out problems with other plugins.
{% endhint %}

#### /fawe threads

*Perm*: `worldedit.threads`  
*Desc*: Print all thread stacks. The output is very long, so it is best used from the console.

#### //heightmapinterface [min] [max]

*Perm*: `fawe.admin`  
*Desc*: Generate the image list and previews for a [heightmap browser](https://github.com/IntellectualSites/HeightMap#a-browser-for-your-own-heightmaps) with the heightmaps on your own server. The page itself has to be added by hand.

## Selection Commands

#### //sel fuzzy

*Perm*: `worldedit.analysis.sel`  
*Desc*: Select all connected blocks of the same type. Left-click a block to start the selection, right-click other blocks to add them. No radius is needed.  
Aliases: `//sel magic`

#### //nbtinfo

*Perm*: `worldedit.nbtinfo`  
*Desc*: Show the [NBT data](https://minecraft.wiki/w/NBT_format) of the block you are looking at  
Aliases: `//nbt`

![Output of //nbtinfo](images/nbtinfo.png)

## Region Commands

#### //air

*Perm*: `worldedit.region.set`  
*Desc*: Set all blocks within the selection to air  
Aliases: `//0`

#### //lay \<pattern>

*Perm*: `worldedit.region.overlay`  
*Desc*: Replace the top block of each column in the selection. `//overlay` places a block on top of it instead.

#### //fall [replace] [-m]

*Perm*: `worldedit.region.fall`  
*Desc*: Make the blocks in the selection fall  
The -m flag will only fall within the vertical selection.

#### //fixblocks

*Perm*: `worldedit.region.fixblocks`  
*Desc*: Corrects the shape and connections of all blocks in the region, based on the surrounding blocks  
Aliases: `//updateblocks`, `//fixconnect`

#### //fixlighting

*Perm*: `worldedit.light.fix`  
*Desc*: Fix the lighting in a selection

#### //removelighting

*Perm*: `worldedit.light.remove`  
*Desc*: Removes the lighting in a selection  
Aliases: `//removelight`

#### //setblocklight

*Perm*: `worldedit.light.set`  
*Desc*: Set block lighting in a selection  
Aliases: `//setlight`

#### //setskylight

*Perm*: `worldedit.light.set`  
*Desc*: Set sky lighting in a selection

#### //hollow [thickness=0] [pattern=air] [-m \<mask>]

*Perm*: `worldedit.region.hollow`  
*Desc*: Hollows out the object contained in this selection.  
Optionally fills the hollowed out part with the given block.  
Thickness is measured in manhattan distance. `0` and `1` both leave a shell that is one block thick.  
The `-m` flag sets which blocks belong to the object. By default, these are all solid blocks.

The shell is only kept where the object touches air (or other non-solid blocks) **inside your selection**. Where the object touches the edge of the selection, its outer blocks are removed too. If the object fills the whole selection, everything is removed, regardless of the thickness.

To keep the whole shell, expand the selection by one block in all directions first:

```
//outset 1
//hollow
```

If the object stands on the ground, don't include the ground in the selection, as it would be treated as part of the object. Expand the selection to the sides and upwards only. The bottom of the object is then left open:

```
//outset -h 1
//expand 1 up
//hollow
```

## History Commands

Except for `//history clear`, these commands require the settings `use-disk` and `use-database`, see [Logging and Rollback](installation/installation.md#logging-and-rollback).  
All `//history` commands can also be used with `//frb`. The time uses s, m, h, d, y, e.g. `3d4h`.  
`worldedit.history.undo.other` is required to find, roll back or restore the edits of other players.

#### //history rollback [-u \<user>] [-r \<radius>] [-t \<time>] [-f]

*Perm*: `worldedit.history.rollback`  
*Desc*: Undo edits by user, radius and time.  
-f restores the edits instead

#### //history restore [-u \<user>] [-r \<radius>] [-t \<time>]

*Perm*: `worldedit.history.restore`  
*Desc*: Redo edits that have been rolled back  
Aliases: `//history rerun`

#### //history find [-u \<user>] [-r \<radius>] [-t \<time>] [-p \<page>]

*Perm*: `worldedit.history.find`  
*Desc*: Find nearby edits  
Aliases: `//history inspect`, `//history search`, `//history near`

#### //history list \<user> [-p \<page>]

*Perm*: `worldedit.history.list`  
*Desc*: List the edits of a player

#### //history info \<user> \<index>

*Perm*: `worldedit.history.info`  
*Desc*: Summarize an edit  
Aliases: `//history summary`, `//history summarize`

#### //history distr \<user> \<index> [-p \<page>]

*Perm*: `worldedit.history.distr`  
*Desc*: View the block distribution of an edit  
Aliases: `//history distribution`

#### //history clear

*Perm*: `worldedit.history.clear`  
*Desc*: Clear your history

#### //history import

*Perm*: `fawe.rollback.import`  
*Desc*: Import the history from the disk into the database

## Clipboard and Schematic Commands

#### //lazycopy [-e] [-b]

*Perm*: `worldedit.clipboard.lazycopy`  
*Desc*: Copy the selection without reading its blocks right away. This is faster than `//copy`, but blocks you change before pasting can end up in the clipboard.  
Flags:  
-e skips copying entities  
-b copies biomes

#### //place [-a] [-o] [-s] [-n] [-e] [-b] [-x]

*Perm*: `worldedit.clipboard.place`  
*Desc*: Places the clipboard's contents without applying transformations (e.g. rotate). The flags are the same as for `//paste`.

#### //download [format]

*Perm*: `worldedit.clipboard.download`  
*Desc*: Uploads your clipboard to the configured web interface and gives you a download link  
Aliases: `/download`

#### /schematic loadall [format] \<filename|url>

*Perm*: `worldedit.clipboard.load`, `worldedit.schematic.load`, `worldedit.schematic.load.web`, `worldedit.schematic.load.asset`  
*Desc*: Load multiple clipboards. Pasting picks one of them at random.  
Flags:  
-o replaces the clipboards that are already loaded  
-r applies a random rotation  
-d picks a new random rotation for each use

#### /schematic unload \<file>

*Perm*: `worldedit.clipboard.clear`, `worldedit.schematic.clear`  
*Desc*: Remove a clipboard from your loaded clipboards. The file name needs its extension.

#### /schematic clear

*Perm*: `worldedit.clipboard.clear`, `worldedit.schematic.clear`  
*Desc*: Clear your clipboard

#### /schematic move \<directory>

*Perm*: `worldedit.schematic.move`, `worldedit.schematic.move.other`  
*Desc*: Move the files of your loaded schematics to another directory. With `per-player-schematics`, the path starts in your own directory, and `worldedit.schematic.move.other` is needed to leave it.

#### /schematic list [filter] [-d] [-n] [-f \<format>] [-p \<page>]

*Perm*: `worldedit.schematic.list`  
*Desc*: List schematics. On top of WorldEdit's options:  
- `mine` and `global` list only your own or only the shared schematics, `all` lists both. This matters if `per-player-schematics` is enabled  
- A directory ending with `/` lists its content, e.g. `/schematic list houses/`  
- Any other text searches the file names  
- `-f` restricts the list to a format

## Generation Commands

#### //image \<url> [randomize=true] [threshold=100] [dimensions]

*Perm*: `worldedit.generation.image`  
*Desc*: Generate an image out of blocks. Only [allowed image hosts](configuration/configuration.md#web-settings) can be used.  
Aliases: `//img`

#### //ore \<mask> \<pattern> \<size> [frequency=10] [rarity=100] [minY=0] [maxY=63]

*Perm*: `worldedit.generation.ore`  
*Desc*: Generates veins of an ore. The frequency is the number of attempts to place a vein, the rarity is the chance of each attempt in percent.

#### //ores \<mask> [-b] [-d]

*Perm*: `worldedit.generation.ore`  
*Desc*: Generates all vanilla ores  
Flags:  
-b uses deepslate ores below y=0  
-d uses deepslate ores inside deepslate, tuff, etc.

#### //caves [size=8] [frequency=40] [rarity=7] [minY=8] [maxY=127] [systemFrequency=1] [individualRarity=25] [pocketChance=0] [pocketMin=0] [pocketMax=3]

*Perm*: `worldedit.generation.caves`  
*Desc*: Generates a cave network

#### //blob \<pattern> [size=5] [radius=5] [roundness=100] [frequency=30] [amplitude=50]

*Perm*: `worldedit.generation.blob`  
*Desc*: Creates a distorted sphere  
Aliases: `//rock`

## Tool Commands

#### /tool inspect

*Perm*: `worldedit.tool.inspect`  
*Desc*: Click a block to see who changed it. This requires the same settings as the [history commands](#history-commands).  
Aliases: `//inspect`

#### /tool featureplacer \<feature>

*Perm*: `worldedit.tool.feature`  
*Desc*: Feature placer tool

#### /tool structureplacer \<structure>

*Perm*: `worldedit.tool.structure`  
*Desc*: Structure placer tool

## Brush Settings

See [Brushes](advanced-features/brushes.md) for an introduction.

#### /primary \<brush>

*Perm*: `worldedit.brush.primary`  
*Desc*: Set the right click brush

#### /secondary \<brush>

*Perm*: `worldedit.brush.secondary`  
*Desc*: Set the left click brush

#### /smask [mask] [-h]

*Perm*: `worldedit.brush.options.mask`, `worldedit.mask.brush`  
*Desc*: Set the [source mask](advanced-features/masks.md#source-masks) of the brush

#### /transform [transform] [-h]

*Perm*: `worldedit.brush.options.transform`, `worldedit.transform.brush`  
*Desc*: Set the [transform](advanced-features/transforms.md) of the brush

#### /target [mode=0]

*Perm*: `worldedit.brush.target`  
*Desc*: Change the [target mode](advanced-features/brushes.md#change-brush-targeting)

#### /targetoffset [offset=0]

*Perm*: `worldedit.brush.targetoffset`  
*Desc*: Move the target point towards you by this number of blocks. A negative number moves it away from you.

#### /scroll [none|clipboard|mask|pattern|range|size|target|target\_offset] [-h]

*Perm*: `worldedit.brush.scroll`  
*Desc*: Choose which setting of the brush is [changed with the mouse wheel](advanced-features/brushes.md#add-brush-actions)

#### /brush savebrush \<name> [-g]

*Perm*: `worldedit.brush.save` (`worldedit.brush.save.other` for `-g`)  
*Desc*: Save your current brush  
use the -g flag to save globally

#### /brush loadbrush \<name>

*Perm*: `worldedit.brush.load`  
*Desc*: Load a brush

#### /brush /listbrush [-p \<page>]

*Perm*: `worldedit.brush.list`  
*Desc*: List all brushes in the brush directory

## Brush Commands

These brushes are only available in FAWE. The others are part of the [WorldEdit brush commands](https://worldedit.enginehub.org/en/latest/commands/#brush-commands).

{% hint style="info" %}
Where a brush takes a height map, use a file from the `heightmap` directory, `#clipboard`, or the link to an image on an [allowed image host](configuration/configuration.md#web-settings).  
Download ready-made heightmaps from [FAWE HeightMaps](https://intellectualsites.github.io/HeightMap/), where you can also preview them and copy the brush command.
{% endhint %}

#### /brush blendball [radius=5] [minFreqDiff=1] [-a] [-m \<mask>]

*Perm*: `worldedit.brush.blendball`  
*Desc*: Smooths and blends terrain  
 - The `-a` flag sets that the brush should only compare air vs existing blocks  
 - `-m` sets a mask to limit blocks being considered for smoothing  
Pic: https://i.imgur.com/cNUQUkj.png \-> https://i.imgur.com/hFOFsNf.png

#### /brush catenary \<pattern> [lengthFactor=1.2] [radius=0] [-h] [-s] [-d]

*Perm*: `worldedit.brush.spline`  
*Desc*: Create a hanging line between two points.  
The lengthFactor controls how long the line is  
The -h flag creates only a shell  
The -s flag selects the clicked point after drawing  
The -d flag makes the line sag towards the direction you are facing

#### /brush circle \<pattern> [radius=5] [filled=false]

*Perm*: `worldedit.brush.sphere`  
*Desc*: Creates a circle which revolves around your facing direction.  
Note: Decrease the brush radius to assist with placement mid-air

#### /brush cliff [radius=5] [heightmap] [rotation=0] [yscale=1] [-r] [-l] [-s]

*Perm*: `worldedit.brush.height`  
*Desc*: This brush flattens terrain and creates cliffs.  
- The `-r` flag enables random off-axis rotation  
- The `-l` flag will work on snow layers  
- The `-s` flag disables smoothing  
Note: With a heightmap, this does the same as `/brush flatten`

#### /brush command \<radius> \<cmd1;cmd2...> [-h]

*Perm*: `worldedit.brush.command`  
*Desc*: Run the commands at the clicked position. Use quotes if a command contains spaces.  
- Your selection will be expanded to the specified size around each point  
- Placeholders: \{x}, \{y}, \{z}, \{world}, \{size}  
- The `-h` flag hides the output of the commands

#### /brush copypaste [radius=5] [-r] [-a]

*Perm*: `worldedit.brush.copy`  
*Desc*: Left click the base of an object to copy.  
Right click to paste  
The -r flag Will apply random rotation on paste  
The -a flag Will apply auto view based rotation on paste  
Note: Works well with the clipboard scroll action  
Video: https://www.youtube.com/watch?v=RPZIaTbqoZw

#### /brush flatten [radius=5] [heightmap] [rotation=0] [yscale=1] [-r] [-l] [-s]

*Perm*: `worldedit.brush.height`  
*Desc*: This brush flattens terrain.  
- The `-r` flag enables random off-axis rotation  
- The `-l` flag will work on snow layers  
- The `-s` flag disables smoothing

#### /brush height [radius=5] [yscale=1] [heightmap] [rotation=0] [-r] [-l] [-s]

*Perm*: `worldedit.brush.height`  
*Desc*: This brush raises and lowers land.  
- The `-r` flag enables random off-axis rotation  
- The `-l` flag will work on snow layers  
- The `-s` flag disables smoothing  
Note: Use a negative yscale to reduce height  
Snow Pic: https://i.imgur.com/Hrzn0I4.png  
This replaces the `/brush heightmap` of WorldEdit, which can be used as an alias.

#### /brush image \<url> [size=5] [yscale=1] [-a] [-f]

*Perm*: `worldedit.brush.image`  
*Desc*: Paints an image onto the surface you are aiming at, using the blocks that match its colors best. The image is projected from the direction you are looking in.  
- `url` is a direct link to the image, e.g. `https://i.imgur.com/Hrzn0I4.png`  
- `size` is the length of the longer side of the image in blocks  
- `yscale` scales the opacity of the image, e.g. `0.5` blends it half with the existing blocks. Any value other than `1` also enables `-a`  
- The `-a` flag uses the transparency of the image. Fully transparent parts are not painted, partially transparent parts are blended with the existing blocks  
- The `-f` flag fades the image out towards its edges, to blend it with the existing terrain. It also enables `-a`  
Example: `/brush image https://i.imgur.com/Hrzn0I4.png 30 -f`  
Note: By default, only images from `i.imgur.com` are allowed. Other hosts can be added to `allowed-image-hosts` in the `web` section of FAWE's `config.yml`.

#### /brush layer \<radius> \<patterns>

*Perm*: `worldedit.brush.layer`  
*Desc*: Replaces terrain with a layer.  
Example: /br layer 5 oak_planks,orange_stained_glass,magenta_stained_glass,black_wool - Places several layers on a surface  
Pic: https://i.imgur.com/XV0vYoX.png

#### /brush line \<pattern> [radius=0] [-h] [-s] [-f]

*Perm*: `worldedit.brush.line`  
*Desc*: Create lines.  
The -h flag creates only a shell  
The -s flag selects the clicked point after drawing  
The -f flag creates a flat line

#### /brush populateschematic \<file|folder|url> [mask] [radius=30] [density=50] [-r]

*Perm*: `worldedit.brush.populateschematic`  
*Desc*: Scatter schematics on a surface. The mask sets the blocks they are placed on, by default these are all solid blocks.  
The -r flag will apply random rotation

#### /brush pull [radius=5] [erodeFaces=6] [erodeRec=0] [fillFaces=1] [fillRec=1]

*Perm*: `worldedit.brush.pull`  
*Desc*: Pull terrain towards you

#### /brush recursive \<pattern> [radius=5] [-d]

*Perm*: `worldedit.brush.recursive`  
*Desc*: Set all connected blocks  
The -d flag Will apply in depth first order  
Note: Set a mask to recurse along specific blocks

#### /brush rock \<pattern> [radius=10] [roundness=100] [frequency=30] [amplitude=50]

*Perm*: `worldedit.brush.rock`  
*Desc*: Creates a distorted sphere

#### /brush scatter \<pattern> [radius=5] [points=5] [distance=1] [-o]

*Perm*: `worldedit.brush.scatter`  
*Desc*: Set a number of blocks randomly on a surface each a certain distance apart.  
The -o flag will overlay the block  
Video: https://youtu.be/RPZIaTbqoZw?t=34s

#### /brush scattercommand \<radius> [points=1] [distance=1] \<cmd1;cmd2...> [-p]

*Perm*: `worldedit.brush.scattercommand`  
*Desc*: Run commands at random points on a surface. Use quotes if a command contains spaces.  
- The distance is the minimum distance between the points  
- Your selection will be expanded to the specified size around each point  
- Placeholders: \{x}, \{y}, \{z}, \{world}, \{size}  
- The `-p` flag shows the output of the commands  
Aliases: `/brush scmd`

#### /brush shatter \<pattern> [radius=10] [count=10]

*Perm*: `worldedit.brush.shatter`  
*Desc*: Creates uneven lines separating terrain into multiple pieces  
Pic: https://i.imgur.com/2xKsZf2.png

#### /brush spline \<pattern> [radius=25]

*Perm*: `worldedit.brush.spline`  
*Desc*: Click to select some objects, click the same block twice to connect the objects.  
Insufficient brush radius, or clicking the wrong spot will result in undesired shapes. The shapes must be simple lines or loops.  
Pic1: http://i.imgur.com/CeRYAoV.jpg \-> http://i.imgur.com/jtM0jA4.png  
Pic2: http://i.imgur.com/bUeyc72.png \-> http://i.imgur.com/tg6MkcF.png  
Tutorial: https://www.planetminecraft.com/blog/fawe-tutorial/

#### /brush stencil \<pattern> [radius=5] [heightmap] [rotation=0] [yscale=1] [-w] [-r]

*Perm*: `worldedit.brush.stencil`  
*Desc*: Use a height map to paint any surface.  
The -w flag will only apply at maximum saturation  
The -r flag will apply random rotation

#### /brush structure \<shape> [radius=5] [density=5] \<structure>

*Perm*: `worldedit.brush.feature`  
*Desc*: Paints Minecraft generation structures

#### /brush surface \<pattern> [radius=5]

*Perm*: `worldedit.brush.surface`  
*Desc*: Paint the surface within the radius

#### /brush surfacespline \<pattern> [radius=0] [tension=0] [bias=0] [continuity=0] [quality=10]

*Perm*: `worldedit.brush.surfacespline`  
*Desc*: Create a spline on the surface  
Video: https://www.youtube.com/watch?v=zSN-2jJxXlM  
Aliases: `/brush sspl`

#### /brush sweep [copies=-1]

*Perm*: `worldedit.brush.sweep`  
*Desc*: Sweeps your clipboard content along a curve.  
Define a curve by selecting the individual points with a brush  
Set [copies] to a value > 0 if you want to have your selection pasted a limited amount of times equally spaced on the curve

## Changed WorldEdit Commands

These commands exist in WorldEdit too, but FAWE changes their permission, options or behavior. Everything that is not mentioned here works as [documented by WorldEdit](https://worldedit.enginehub.org/en/latest/commands/).

### Permissions

| Command | Permission in FAWE | Permission in WorldEdit |
|---------|--------------------|-------------------------|
| `//sel` | `worldedit.analysis.sel` | None |
| `/toggleplace` | `worldedit.toggleplace` | None |
| `/tool none`, `/brush none`, `/none` | `worldedit.tool.none` | None |
| `/worldedit cui` | `worldedit.cui` | None |
| `/worldedit trace` | `worldedit.trace` | None |
| `/worldedit tz` | `worldedit.timezone` | None |
| `/brush erode` | `worldedit.brush.erode` | `worldedit.brush.morph` |
| `/mask` | `worldedit.brush.options.mask` or `worldedit.mask.brush` | `worldedit.brush.options.mask` |

The schematic commands need additional permissions for some actions. "Other players" only applies if `per-player-schematics` is enabled.

| Permission | Required to |
|------------|-------------|
| `worldedit.schematic.load.web` | Load a schematic from a `url:` |
| `worldedit.schematic.load.other` | Load schematics of other players |
| `worldedit.schematic.list.other` | List schematics of other players |
| `worldedit.schematic.delete.other` | Delete or overwrite schematics of other players |
| `worldedit.schematic.save.other` | Save to a path that contains `../` |
| `worldedit.schematic.save.global` | Save outside of your own directory with `/schematic save -g` |

### Options

Options in this table are added by FAWE, or have a different default or meaning than in WorldEdit.

| Command | Difference |
|---------|------------|
| `//copy` | `-c` sets the origin of the clipboard to the center of the selection, at its lowest y-level |
| `//paste` | `-x` removes the existing entities in the affected region |
| `//move [count] [direction] [replace]` | Only accepts a direction, such as `north` or `up`. Offsets like `1,0,2` are not available |
| `//deform` | `-l` is not available |
| `//distr` | `-m` is not available |
| `//sel` | Adds `fuzzy` and `polyhedral`, `polyextend` is not available |
| `//regen [seed] [biome]` | `biome` to use for the regeneration (overworld only), `-r` uses a random seed. `-c` is not available |
| `//drain <radius>` | `-p` also removes water plants. The radius can be an expression |
| `//fill <pattern> <radius> [depth] [direction]` | `direction` to fill in, default: `down`. The radius can be an expression |
| `//fillr <pattern> <radius> [depth]` | The radius can be an expression |
| `//hcyl <pattern> <radii> [height] [thickness]` | `thickness` of the shell |
| `/pumpkins [size] [density]` | `density` of the patches, default: `0.02` |
| `/restore` | `-b` restores biomes, `-e` restores entities |
| `/jumpto [world,x,y,z]` | Teleports you to a location instead of the block you are looking at, `-f` forces the teleport |
| `/removeabove [size] [height]`, `/removebelow [size] [height]` | `height` does not count the block at your own position, so one more block is removed than in WorldEdit |
| `/schematic load <filename> [format]` | The format is detected if you do not specify it. `-r` applies a random rotation, `-d` picks a new one for each use |
| `/schematic save <filename> [format]` | `format` defaults to `fast` instead of `sponge`. `-g` saves outside of your own directory if `per-player-schematics` is enabled |
| `/schematic share [name] [destination] [format]` | `destination` defaults to `arkitektonika` instead of `ehpaste`, `format` to `fast` |
| `/schematic delete <filename>` | `*` deletes the files of all schematics you have loaded |
| `/mask`, `/material` | `-h` changes the brush in your offhand |

`/schematic list` and `//hollow` also have more options, see [Clipboard and Schematic Commands](#clipboard-and-schematic-commands) and [Region Commands](#region-commands).

#### Brushes

| Brush | Difference |
|-------|------------|
| `/brush sphere` | `-f` creates falling spheres. Sand and gravel always fall, unless you use `-h` |
| `/brush cylinder <pattern> [radius] [height] [thickness]` | `thickness` of the shell, requires `-h` |
| `/brush clipboard` | `-r` applies a random rotation for each paste. `-v` is not available |
| `/brush splatter <pattern> [radius=5] [points=1] [recursion=5] [solid=true]` | `points` is the number of splotches, `recursion` their size. `solid` picks one block per splotch instead of one per block. Replaces the `decay` of WorldEdit, and the radius defaults to `5` instead of `2` |
| `/brush erode [radius=5] [erodeFaces=2] [erodeRec=1] [fillFaces=5] [fillRec=1]` | Number of faces and iterations for eroding and filling |
| `/brush gravity` | `-h` takes no height, it always starts at the top of the world |
| `/brush snowsmooth` | `iterations` defaults to `1` instead of `4` |
| `/brush heightmap` | An alias of [`/brush height`](#brush-commands), which has different arguments and needs `worldedit.brush.height` instead of `worldedit.brush.heightmap` |

### Behavior

* **Confirmation**: Commands that edit a selection, such as `//set`, `//copy` or `//stack`, must be confirmed with [`//confirm`](#confirm) if the selection covers more than 524,288 columns of blocks (2,048 chunks). The same applies if you undo or redo more than 50 edits at once. You have 15 seconds to do so. This can be disabled with `confirm-large` in the [configuration](configuration/configuration.md).
* **Limits**: The maximum radius of commands, brushes, `/butcher` and the super pickaxe comes from the [limits](configuration/configuration.md) of the player instead of the `worldedit-config.yml`. `//copy`, `//cut` and `//smooth` are also refused if the selection has at least `max-checks` blocks, and `//cut` if it has at least `max-changes` blocks.
* **`//fast`**: Also disables the history. Edits you make in fast mode cannot be undone, and `/undo` does not work until you turn fast mode off.
* **`//rotate` and `//flip`**: If you use several of them, each one is applied to the result of the previous one. The result can differ from WorldEdit.
* **`//line`**: Only works with cuboid selections. WorldEdit also supports convex selections.
* **`//pos1` and `//pos2`**: Positions outside the height limits of the world are moved to the nearest valid height.
* **`//size -c`**: Lists every clipboard if you have loaded multiple schematics.
* **`/clearclipboard`**: Also deletes the clipboard that is saved on the disk.
* **`//generate`, `//deform`, `//regen`, `//cyl`, `//cone`, `//sphere` and `//pyramid`**: Whether you are moved to a free position afterwards depends on `general.unstuck-on-generate`.
* **`/worldedit reload`**: Also reloads the configuration of FAWE. Restart the server to apply changed translations.

### Aliases

| Command | Additional aliases |
|---------|--------------------|
| `//copy` | `//cp` |
| `//paste` | `//p`, `//pa` |
| `//move` | `//mv` |
| `//pos1`, `//pos2` | `//1`, `//2` |
| `//feature` | `//placefeature` |
| `/clearclipboard` | `//clearclip`, `//cc` |
| `/biomelist` | `//listbiomes` |
| `/ceil` | `//ceiling` |
| `/material` | `/mat`, `/pattern` |
| `/tracemask` | `/targetmask`, `/tarmask`, `/tm` |
| `/tool farwand` | `//warwand` |

Most WorldEdit commands with a single slash also work with two, such as `//up`, `//thru`, `//jumpto`, `//unstuck`, `//butcher`, `//remove` or `//chunkinfo`. `/brush copy` and `/brush splat` are not available, use `/brush clipboard` and `/brush splatter`.

## WorldEdit Features Missing in FAWE

The WorldEdit documentation covers the latest WorldEdit version. These parts of it are not available in FAWE 2.16.3:

* `//placement`, `//revolve`, `//replacebiome`, `//pos` and `//update`
* `/worldedit report`, use [`/fawe debugpaste`](#fawe-debugpaste) instead
* The masks `#fullcube`, `#exposed` and `#clipboard`
