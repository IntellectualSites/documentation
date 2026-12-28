---
description: Admin, bypass and region permissions of FAWE.
---

# Permissions

{% hint style="success" %}
The permissions of the commands are listed in the [WorldEdit documentation](https://worldedit.enginehub.org/en/latest/permissions/). For the commands that FAWE adds, see [Commands and Permissions](../main-commands-and-permissions.md).
{% endhint %}

## Admin permissions

- `fawe.admin` (allow bypassing through `/wea` command)
- `fawe.bypass` (automatically bypass WorldEdit restrictions and limits)
- `fawe.bypass.regions` (bypass the region restrictions)
- `worldedit.anyblock` (bypass `disallowed-blocks` in the `worldedit-config.yml`)
- `worldedit.anyblock.nbt` (use blocks with custom NBT data)
- `worldedit.anyblock.default-nbt` (use blocks that have NBT data by default, without allowing custom NBT data)
- `worldedit.setnbt` (keep the NBT data of placed blocks in survival simulation. Without it, the NBT data is removed)
- `worldedit.limit.unrestricted` and `worldedit.timeout.unrestricted` (go beyond the maximum of `//limit` and `//timeout`)
- `worldedit.override.bedrock` (break bedrock with the super pickaxe)
- `worldedit.error.detailed` (show the stack trace of an error when hovering over its message)
- `worldedit.inventory.unrestricted` (bypass inventory restrictions if those are enabled)

## User permissions

- `fawe.limit.<limitgroup>` (Grants the user the specific group of limits. With the limitgroup `unlimited` all limits are infinite.)
- [`fawe.permpack.basic`](https://github.com/IntellectualSites/FastAsyncWorldEdit/blob/main/worldedit-bukkit/src/main/resources/plugin.yml#L31) (A bunch of WorldEdit permissions which are okay to use on a creative server)
- `fawe.pattern.typeswap.regex` (Use regular expressions in the [`#typeswap` pattern](../advanced-features/patterns.md))
- `worldedit.navigation.jumpto.tool` (Access to the "jumpto" tool)
- `worldedit.navigation.thru.tool` (Access to the "thru" tool)

## Region permissions

FAWE by default is restricted to regions, this is useful for servers wanting to give ordinary players access to WorldEdit. To enable region restrictions, set config setting `region-restrictions` true, and give players the appropriate region permission.  If you want an admin to be able to WorldEdit anywhere using the `//wea` command, give them the `fawe.admin` permission.

### WorldGuard

Restriction-Permissions if the Plugin [WorldGuard](https://dev.bukkit.org/projects/worldguard) is used.

- `fawe.worldguard` - Allow WorldGuard region owners (`/rg addowner ...`) to use WorldEdit.
- `fawe.worldguard.member` - Allow WorldGuard region members (`/rg addmember ...`) to use WorldEdit.
- `fawe.worldguardflag` - Also check the `build`, `block-place` and `block-break` flags at the player's position. The player cannot use WorldEdit if they deny building.
- `worldguard.region.bypass` or `worldguard.region.bypass.<world>` - Allow WorldEdit in all WorldGuard regions.

### PlotSquared

Restriction-Permissions if the Plugin [PlotSquared](https://www.spigotmc.org/resources/77506) is used.

- `fawe.plotsquared` - Allow PlotSquared owners (`/plot setowner ...`) and trusted (`/plot trust ...`) to use WorldEdit.
- `fawe.plotsquared.member` - Allows PlotSquared members (`/plot add ...`) to use WorldEdit.
- `fawe.plotsquared.admin` - Allows WorldEdit in any PlotSquared plots (but not on roads).

{% hint style="info" %}
The `fawe.plotsquared` permission is activated by default in the [plugin.yml](https://github.com/IntellectualSites/FastAsyncWorldEdit/blob/e40a657faf993536133b2e1bbe771a5c96619bd7/worldedit-bukkit/src/main/resources/plugin.yml#L14-L17)! For a permission override it is advised to use this permission instead of the child `fawe.plotsquared.trusted` because of a higher prioritization.
{% endhint %}

### GriefPrevention

Restriction-Permissions if the Plugin [GriefPrevention](https://www.spigotmc.org/resources/1884) is used.

- `fawe.griefprevention`

### Towny Advanced

Restriction-Permissions if the Plugin [Towny Advanced](https://www.spigotmc.org/resources/72694) is used.

- `fawe.towny`
- `fawe.towny.<rank>` - Allow residents with this town rank to use WorldEdit in their town.
- `fawe.towny.*` - Allow all residents to use WorldEdit in their town.

## Extended WorldEdit permissions

See also the [changed permissions](../main-commands-and-permissions.md#permissions) of the commands.

- `worldedit.history.undo.other` and `worldedit.history.redo.other` (use `/undo` and `/redo` on the edits of other players)
- `worldedit.schematic.load.other` (allow loading of schematics in the main schematics folder via `../` when per-player-schematics are enabled)
- `worldedit.schematic.save.other` (allow saving of schematics in the main schematics folder via `../` when per-player-schematics are enabled)
