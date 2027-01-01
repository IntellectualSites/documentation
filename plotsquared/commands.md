---
description: All PlotSquared commands with their syntax, aliases and permissions.
---

# Commands

## Introduction

All commands start with `/plot` unless configured otherwise.

As an alternative or shortcut, you can use the following aliases:
`plots, p, plotsquared, p2, ps, 2, plotme`

## Command Overview

PlotSquared has a lot of commands for different purposes. Here you find the complete command list with syntax and permissions.

Command categories:

* [Basics](#basics)
* [Info](#info)
* [Teleport](#teleport)
* [Chat](#chat)
* [Claiming](#claiming)
* [Settings](#settings)
* [Schematic](#schematic)
* [Rating](#rating)
* [Administration](#administration)
* [Debug](#debug)
* [Other permissions](#other-permissions)

{% hint style="info" %}
If a command or permission contains the `Secondary` description, it means that a command supports several sub-commands or has several purposes. Furthermore, permissions with `.admin` contain administrative overrides.
{% endhint %}

{% hint style="info" %}
You can check out our [permission packs](permission/permission-packs.md) to avoid redundant permission assignments.
{% endhint %}

---

## Basics

### HELP

Get this help menu of PlotSquared.

**Usage:**
`/plot help [category|#]`

**Aliases:**
`[ ? ]`

**Permissions:**
`plots.use` - Access to the command `/plot help`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Help.java)

### CONFIRM

This is used to confirm your last command input when PlotSquared asks you for it. This is a security measure to prevent unintended or careless execution of some commands.

**Usage:**
`/plot confirm`

**Permissions:**
`plots.confirm` - Access to the command `/plot confirm`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Confirm.java)

---

## Info

### INFO

Display the plot info.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

With `-f` you get the administrative override to bypass the `hide-info` flag.

You can [hide certain flags](plot-flags.md#hide-flags-from-the-plot-info) from the output of `/plot info`. `/plot info flags` always shows all of them.

**Usage:**

_Primary:_

* `/plot [[world;]X;Z] info [-f]`
* `/plot info [[world;]X;Z] [-f]`

_Secondary:_

* `/plot [[world;]X;Z] info [-f] <category: members, alias, biome, seen, denied, flags, id, size, trusted, owner, rating, likes, creationdate>`
* `/plot info [[world;]X;Z] [-f] <category: members, alias, biome, seen, denied, flags, id, size, trusted, owner, rating, likes, creationdate>`

**Aliases:**
`[ i ]`

**Permissions:**

_Primary:_

* `plots.info` - Access to the command `/plot info`

_Secondary:_

* `plots.admin.info.force` - Access to the command flag `-f`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Info.java)

### LIST

Display a list of the existing plots on the server.

This output can be specified / filtered with further arguments.

**Usage:**

_Primary:_

* `/plot list <forsale | mine | shared | world | top | all | unowned | <player> | <world> | done | expired | area | fuzzy <search...>> [#]`

_Secondary:_

* `/plot list fuzzy <search...> [#]`

**Aliases:**
`[ l, find, search ]`

**Permissions:**

_Primary:_

* `plots.list` - Access to the command `/plot list`

_Secondary:_

* `plots.list.forsale` - Access to the command `/plot list forsale`
* `plots.list.mine` - Access to the command `/plot list mine`
* `plots.list.shared` - Access to the command `/plot list shared`
* `plots.list.world` - Access to the command `/plot list world`
* `plots.list.top` - Access to the command `/plot list top`
* `plots.list.all` - Access to the command `/plot list all`
* `plots.list.unowned` - Access to the command `/plot list unowned`
* `plots.list.player` - Access to the command `/plot list <player>`
* `plots.list.world.<world>` - Access to the command `/plot list <world>`. Also requires `plots.list.world`
* `plots.list.done` - Access to the command `/plot list done`
* `plots.list.expired` - Access to the command `/plot list expired`
* `plots.list.area` - Access to the command `/plot list area`
* `plots.list.fuzzy` - Access to the command `/plot list fuzzy <search...>`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/ListCmd.java)

### TARGET

Target a plot with your compass.

**Usage:**
`/plot target <<X;Z> | nearest>`

**Permissions:**
`plots.target` - Access to the command `/plot target`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Target.java)

### CAPS

Show plot mob and entity caps.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] caps`

**Permissions:**

_Primary:_

* `plots.caps` - Access to the command `/plot caps`

_Secondary:_

* `plots.admin.caps.other` - Administrative override to manage caps at other plots

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Caps.java)

### NEAR

Display the players that are on the plot you are standing on. Vanished players you can't see are not listed.

**Usage:**
`/plot near`

**Aliases:**
`[ n ]`

**Permissions:**
`plots.near` - Access to the command `/plot near`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Near.java)

---

## Teleport

### HOME

Teleport to your own plot(s).

**Usage:**

normal:

* `/plot home`
* `/plot home <#>`
* `/plot home <area/world> <#>`

alias:

* `/plot home <alias>`

coordinates:

* `/plot home <X>;<Z>`
* `/plot home <area/world> <X>;<Z>`
* `/plot home <area/world>;<X>;<Z>`

**Aliases:**
`[ h ]`

**Permissions:**

_Primary:_

* `plots.home` - Access to the command `/plot home`

_Secondary:_

* `plots.visit.owned` - Access to visit owned plots

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/HomeCommand.java)

### VISIT

Use this command to go to the plot of a specific player.

If no **plot number** is specified, you will be taken to the player's first (= oldest) plot. With the plot number, you can cycle forwards and backwards by entering numerical values. The first plot therefore also corresponds to plot number "1". With the keyword "last" (or "n"), you get to the latest (= newest) plot of the player. This corresponds to the plot number "-1".

normal:

* `/plot visit <player>`
* `/plot visit <player> <plot number | negative plot number | 'last' or 'n'>`
* `/plot visit <player> <area/world>`
* `/plot visit <player> <area/world> <plot number | negative plot number | 'last' or 'n'>`

alias:

* `/plot visit <alias>`

coordinates:

* `/plot visit <X>;<Z>`
* `/plot visit <area/world>;<X>;<Z>`

**Aliases:**
`[ v, tp, teleport, goto, warp ]`

**Permissions:**

_Primary:_

* `plots.visit` - Access to the command `/plot visit`
* `plots.visit.other` - Access to visit other people's plots

_Secondary:_

* `plots.visit.unowned` - Access to visit unowned plots
* `plots.visit.owned` - Access to visit owned plots
* `plots.visit.shared` - Access to visit shared plots
* `plots.visit.denied` - Access to visit plots where the player is denied
* `plots.admin.visit.untrusted` - Access to visit plots where the player is not trusted to

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Visit.java)

### MIDDLE

Teleport to the center of the plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] middle`

**Aliases:**
`[ center, centre ]`

**Permissions:**
`plots.middle` - Access to the command `/plot middle`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Middle.java)

---

## Chat

### COMMENT

Comment on a plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] comment <message-type: owner | public | report (= for staff)> <comment>`

**Aliases:**
`[ msg ]`

**Permissions:**
`plots.comment` - Access to the command `/plot comment`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Comment.java)

### INBOX

List the comments for a plot / delete a message or clear the comment list.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**

_Primary:_

* `/plot [[world;]X;Z] inbox`

_Secondary:_

* `/plot [[world;]X;Z] inbox <message-type: owner | public | report> [delete <index> | clear | page]`

**Permissions:**
`plots.inbox` - Access to the command `/plot inbox`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Inbox.java)

---

## Claiming

### BUY

Buy the plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

For this command, the economy feature has to be activated in the `worlds.yml` for this world. You can also change the [command prices](configuration/worlds.md#command-prices) there.

**Usage:**
`/plot [[world;]X;Z] buy`

**Permissions:**
`plots.buy` - Access to `/plot buy`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Buy.java)

### CLAIM

Claim the current plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

If the economy feature is activated in the `worlds.yml` for this world, claiming can cost money. If you activated the "specify_on_claim" option in the `worlds.yml` you can define a plot-schematic.

**Usage:**

_Primary:_

* `/plot [[world;]X;Z] claim`

_Secondary:_

* `/plot [[world;]X;Z] claim <schematic>`

**Aliases:**
`[ c ]`

**Permissions:**

_Primary:_

* `plots.claim` - Access to `/plot claim`
* `plots.plot.<max plot amount>` - Limit the amounts of plots a player can claim

_Secondary:_

* `plots.claim.<schem>` - Dynamic permission associated with your schematic, if used.
* `plots.admin.command.schematic` - Administrative access to schematic claims.

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Claim.java)

### AUTO

Claim the nearest free plot in your world. If the economy feature is activated in the `worlds.yml` for this world, claiming can cost money.

**Usage:**
`/plot auto [length, width]`

**Aliases:**
`[ a ]`

**Permissions:**

_Primary:_

* `plots.auto` - Access to the command `/plot auto`
* `plots.plot.<max plot amount>` - Limit the amounts of plots a player can claim

_Secondary:_

* `plots.claim.<schem>` - Dynamic permission associated with your schematic, if used.
* `plots.auto.mega` - Access to the length and width arguments
* `plots.admin.command.schematic` - Administrative access to schematic claims.

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Auto.java)

### LEAVE

Leave a plot you have been added to or trusted on. The plot owner cannot leave their own plot.

**Usage:**
`/plot leave`

**Permissions:**
`plots.leave` - Access to the command `/plot leave`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Leave.java)

---

## Settings

### SETOWNER

Set the plot owner.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] setowner <player>`

**Aliases:**
`[ owner, so, seto ]`

**Permissions:**

_Primary:_

* `plots.admin.command.setowner`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Owner.java)

### ADD

Add one or more players to the plot.

"Added" players can build on the plot if the plot owner is online (see [Plot Membership Tiers](plot-membership-tiers.md)).

If the economy feature is activated in the `worlds.yml` for this world, adding players can cost money (see [Command Prices](configuration/worlds.md#command-prices)).

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] add <player | *>`

**Permissions:**

_Primary:_

* `plots.add` - Access to the command `/plot add`
* `plots.add.<amount>` - Specifying the amount of people the plot owner can add

_Secondary:_

* `plots.admin.command.trust` - Administrative override
* `plots.trust.everyone` - Access to add everyone via `*`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Add.java)

### TRUST

Add one or more players to the plot.

This gives the players more permissions than the normal [/plot add](#add) command: Trusted players can build on the plot at any time and use WorldEdit (see [Plot Membership Tiers](plot-membership-tiers.md)).

If the economy feature is activated in the `worlds.yml` for this world, trusting players can cost money (see [Command Prices](configuration/worlds.md#command-prices)).

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] trust <player | *>`

**Aliases:**
`[ t ]`

**Permissions:**

_Primary:_

* `plots.trust` - Access to the command `/plot trust`
* `plots.trust.<amount>` - Specifying the amount of people the plot owner can trust

_Secondary:_

* `plots.admin.command.trust` - Administrative override
* `plots.trust.everyone` - Access to trust everyone via `*`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Trust.java)

### REMOVE

Remove a player from a plot. This includes "whitelisted" players ([ADD](#add), [TRUST](#trust)) and "blacklisted" players ([DENY](#deny)) of the plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] remove <player | *>`

**Aliases:**
`[ r, untrust, ut, undeny, ud, unban, pardon ]`

**Permissions:**

_Primary:_

* `plots.remove` - Access to the command `/plot remove`

_Secondary:_

* `plots.admin.command.remove` - Administrative override

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Remove.java)

### DENY

Deny a user from entering a plot. With this command, you add them to the "blacklist" of the plot (see [Plot Membership Tiers](plot-membership-tiers.md)).

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] deny <player | *>`

**Aliases:**
`[ d, ban ]`

**Permissions:**

_Primary:_

* `plots.deny` - Access to the command `/plot deny`
* `plots.deny.<amount>` - Specifying the amount of people the plot owner can deny

_Secondary:_

* `plots.admin.command.deny` - Administrative override
* `plots.admin.entry.denied` - Administrative override to bypass plot deny
* `plots.deny.everyone` - Access to deny everyone via `*`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Deny.java)

### GRANT

Manage plot grants. A plot grant is like a "coupon" for players for new plots. When a player has reached the plot limit (`plots.plot.<max plot amount>`) they can claim or buy more plots if they have plot grants available. Plot grants expire upon use. Deleting the plot does not recover the redeemed grant.

**Usage:**
`/plot grant <check | add> [player]`

**Permissions:**

* `plots.grant` - Access to the command `/plot grant`
* `plots.grant.check` - Access to the command `/plot grant check`
* `plots.grant.add` - Access to the command `/plot grant add`
* `plots.plot.<max plot amount>` - Limit the amounts of plots a player can claim

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Grant.java)

### KICK

Kick a player from your plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] kick <player | *>`

**Aliases:**
`[ k ]`

**Permissions:**

_Primary:_

* `plots.kick` - Access to the command `/plot kick`

_Secondary:_

* `plots.admin.command.kick` - Administrative override

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Kick.java)

### MERGE

Merge the plot with another plot(s).

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

By default `removeroads` is set to `true`. This argument removes the plot road located in the merged plot group (recommended).

**Usage:**
`/plot [[world;]X;Z] merge <all | n | e | s | w> [removeroads]`

**Aliases:**
`[ m ]`

**Permissions:**

_Primary:_

* `plots.merge` - Access to the command `/plot merge`

_Secondary:_

* `plots.merge.<amount>` - Limit the amount of plots a player can merge to a mega plot
* `plots.merge.all` - Access to merge in all directions with `all`
* `plots.merge.other` - Access to merge the plot with other people
* `plots.merge.keeproad` - Access to use the keeproad argument
* `plots.admin.command.merge` - Administrative override
* `plots.admin.command.merge.other.offline` - Administrative override to merge with plots of offline players

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Merge.java)

### UNLINK

Unlink a merged plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

By default `createroads` is set to `true`. This argument regenerates the plot road between the plots from the previous merge.

**Usage:**
`/plot [[world;]X;Z] unlink [createroads]`

**Aliases:**
`[ u, unmerge ]`

**Permissions:**

_Primary:_

* `plots.unlink` - Access to the command `/plot unlink`

_Secondary:_

* `plots.admin.command.unlink` - Administrative override

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Unlink.java)

### SETHOME

Set the plot home.

The plot home is the location where the player will teleport when using the `/plot home` or `/plot visit` command. With the argument `none` you reset the position to the default home location of this plot world.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] set home [none]`

**Aliases:**
`[ sh, seth, sethome ]`

**Permissions:**

_Primary:_

* `plots.set.home` - Access to the command `/plot set home`

_Secondary:_

* `plots.admin.command.sethome` - Administrative override to set the home of other plots

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/SetHome.java)

### ALIAS

Set the "plot name".

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**

* `/plot [[world;]X;Z] alias set <alias>`
* `/plot [[world;]X;Z] alias remove <alias>`

**Aliases:**
`[ setalias, sa, name, rename, setname, seta, nameplot ]`

**Permissions:**

_Primary:_

* `plots.alias` - Access to the command `/plot alias`
* `plots.alias.set` - Access to the command `/plot alias set`
* `plots.alias.remove` - Access to the command `/plot alias remove`

_Secondary:_

* `plots.admin.alias.set` - Administrative override to set an alias
* `plots.admin.alias.remove` - Administrative override to remove an alias

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Alias.java)

### SETDESCRIPTION

Set the plot description.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] desc <description>`

**Aliases:**
`[ desc, setdesc, setd, description ]`

**Permissions:**

_Primary:_

* `plots.set.desc` - Access to the command `/plot desc`

_Secondary:_

* `plots.admin.command.setdescription` - Administrative override to set the description of other plots

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Desc.java)

### MUSIC

Play music in a plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] music`

**Permissions:**

_Primary:_

* `plots.music` - Access to the command `/plot music`

_Secondary:_

* `plots.admin.music.other` - Administrative override to play music on other plots

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Music.java)

### SETBIOME

List all possible biomes or change the plot biome. (You can change the biome with WorldEdit / FAWE too.) If you clear or delete the plot, you reset the biome setting too, so the default biome (changeable in the `worlds.yml`) will be used.

If the economy feature is activated in the `worlds.yml` for this world, changing the biome with this command can cost money (see [Command Prices](configuration/worlds.md#command-prices)).

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] biome [biome]`

**Aliases:**
`[ biome, sb, setb, b ]`

**Permissions:**

_Primary:_

* `plots.set.biome` - Access to the command `/plot set biome`

_Secondary:_

* `plots.admin.command.setbiome` - Administrative override to set the biome of other plots

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Biome.java)

### SETFLAG

Manage the flags of a plot (see [Plot Flags](plot-flags.md)).

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**

_Primary:_

* `/plot [[world;]X;Z] flag`

_Secondary:_

* `/plot [[world;]X;Z] flag list`
* `/plot [[world;]X;Z] flag info <flag>`
* `/plot [[world;]X;Z] flag set <flag> <value>`
* `/plot [[world;]X;Z] flag add <flag> <values>`
* `/plot [[world;]X;Z] flag remove <flag> [values]`

**Aliases:**
`[ f, flag ]`

**Permissions:**

_Primary:_

* `plots.flag` - Access to the command `/plot flag`

_Secondary:_

* `plots.set.flag` - Access to the command `/plot flag set`
* `plots.set.flag.<flag>` - Access to change this flag
* `plots.set.flag.<flag>.<value>` - Access to set this flag to this value. For number flags, the value is the highest allowed number
* `plots.set.flag.other` - Access to set flag on other people's plots
* `plots.flag.add` - Access to the command `/plot flag add`
* `plots.flag.remove` - Access to the command `/plot flag remove`
* `plots.flag.info` - Access to the command `/plot flag info`
* `plots.flag.list` and `plots.flag.list.other` - Access to the command `/plot flag list`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/FlagCommand.java)

### DONE

Mark a plot as "done". This means that even the plot owner and plot members can no longer build on the plot. This is useful, for example, in building competitions with a fixed deadline.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] done`

**Aliases:**
`[ submit ]`

**Permissions:**

_Primary:_

* `plots.done` - Access to the command `/plot done`

_Secondary:_

* `plots.admin.command.done` - Administrative override

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Done.java)

### CONTINUE

This removes a previously set "done" marker so that the players can continue building on the plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] continue`

**Permissions:**

_Primary:_

* `plots.continue` - Access to the command `/plot continue`

_Secondary:_

* `plots.admin.command.continue` - Administrative override

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Continue.java)

### TOGGLE

Toggle per user settings.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] toggle <chat | chatspy | clear-confirmation | time | titles | worldedit | debug>`

See [Plot Chat](plot-chat.md) for more information about `/plot toggle chat`.

**Aliases:**
`[ attribute ]`

**Permissions:**

_Primary:_

* `plots.toggle` - Access to the command `/plot toggle`

_Secondary:_

* `plots.toggle.chat` - Access to the command `/plot toggle chat`
* `plots.admin.command.chatspy` - Access to the command `/plot toggle chatspy`
* `plots.admin.command.autoclear` - Access to the command `/plot toggle clear-confirmation`
* `plots.toggle.time` - Access to the command `/plot toggle time`
* `plots.toggle.titles` - Access to the command `/plot toggle titles`
* `plots.toggle.debug` - Access to the command `/plot toggle debug`
* `plots.worldedit.bypass` - Access to the command `/plot toggle worldedit`
* `plots.admin.debug.other` - Administrative override to see the debug messages of other plots

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Toggle.java)

### SET

Set a plot value.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] set <biome | alias | home | floor | wall | all | air | main | middle | outline | border> <value...> [-b]`

Add `-b` to the end of the command to skip the [automatic backup](plot-backups.md#skipping-automatic-backups) when setting a [plot component](customization/plot-components.md). It does not apply to `biome`, `alias` and `home`.

**Aliases:**
`[ s ]`

**Permissions:**

_Primary:_

* `plots.set` - Access to the command `/plot set`

_Secondary:_

* `plots.set.<component>` - Access to set this plot component, e.g. `plots.set.floor`
* `plots.set.alias` - Shows `alias` in the tab completion of `/plot set`. To set an alias, `plots.alias` and `plots.alias.set` are needed
* `plots.admin.unsafe` - Access to use blocks that are not allowed in plot components
* `plots.backup.bypass` - Access to the `-b` flag

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Set.java)

### COPY

Copy a plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located. It represents the original plot for the copy action.

The second plot location argument defines the target plot into which the copy is pasted.

**Usage:**
`/plot [[world;]X;Z] copy <X;Z>`

**Aliases:**
`[ copypaste ]`

**Permissions:**

_Primary:_

* `plots.copy` - Access to the command `/plot copy`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Copy.java)

### MOVE

Move a plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located. It represents the original plot for the move action.

The second plot location argument defines the target plot to which the original plot is moved. (After the move, the original plot is reset.)

**Usage:**
`/plot [[world;]X;Z] move <X;Z>`

**Permissions:**

_Primary:_

* `plots.move` - Access to the command `/plot move`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Move.java)

### SWAP

Swap two plots.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

The second plot location argument defines the other plot for the swap action.

**Usage:**
`/plot [[world;]X;Z] swap <X;Z>`

**Aliases:**
`[ switch ]`

**Permissions:**

_Primary:_

* `plots.swap` - Access to the command `/plot swap`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Swap.java)

### BACKUP

Manage plot backups.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] backup <save | list | load>`

**Permissions:**

_Primary:_

* `plots.backup` - Access to the command `/plot backup`

_Secondary:_

* `plots.backup.save` - Access to the command `/plot backup save`
* `plots.backup.list` - Access to the command `/plot backup list`
* `plots.backup.load` - Access to the command `/plot backup load`
* `plots.admin.backup.other` - Administrative override to manage backups at other plots

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Backup.java)

### CLEAR

Clear the plot you stand on. It doesn't reset any plot settings or flag (except the biome setting).

If the economy feature is activated in the `worlds.yml` for this world, clearing the plot can cost money (see [Command Prices](configuration/worlds.md#command-prices)).

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] clear [-b]`

Add `-b` to skip the [automatic backup](plot-backups.md#skipping-automatic-backups).

**Aliases:**
`[ reset ]`

**Permissions:**

_Primary:_

* `plots.clear` - Access to the command `/plot clear`

_Secondary:_

* `plots.admin.command.clear` - Administrative override
* `plots.backup.bypass` - Access to the `-b` flag

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Clear.java)

### DELETE

Delete the plot you stand on.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] delete`

**Aliases:**
`[ dispose, del ]`

**Permissions:**

_Primary:_

* `plots.delete` - Access to the command `/plot delete`

_Secondary:_

* `plots.admin.command.delete` - Administrative override to delete plots.

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Delete.java)

---

## Schematic

### LOAD

List the plot snapshots (after: `/plot save`) or load a snapshot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**

* `/plot [[world;]X;Z] load`
* `/plot [[world;]X;Z] load <index>`

**Aliases:**
`[ restore ]`

**Permissions:**

_Primary:_

* `plots.load` - Access to the command `/plot load`

_Secondary:_

* `plots.admin.command.load` - Administrative override to load a plot.

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Load.java)

### DOWNLOAD

Download your plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] download [schem | world]`

**Aliases:**
`[ dl ]`

**Permissions:**

_Primary:_

* `plots.download` - Access to the command `/plot download`
* `plots.download.world` - Access to the command `/plot download world`

_Secondary:_

* `plots.admin.command.download` - Administrative override to download other plots

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Download.java)

### SCHEMATIC

Use and manage the plot schematics.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] schematic <save | saveall | paste | list>`

**Aliases:**
`[ schem ]`

**Permissions:**

_Primary:_

* `plots.schematic` - Access to the command `/plot schematic`

_Secondary:_

* `plots.admin.command.schematic.paste` - Administrative override to paste schematics
* `plots.admin.command.schematic.save` - Administrative override to save schematics
* `plots.schematic.save` - Access to the command `/plot schematic save`
* `plots.schematic.paste` - Access to the command `/plot schematic paste`
* `plots.schematic.list` - Access to the command `/plot schematic list`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/SchematicCmd.java)

---

## Rating

### LIKE

Like a plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] like [next | purge]`

**Permissions:**

_Primary:_

* `plots.like` - Access to the command `/plot like`

_Secondary:_

* `plots.admin.command.purge.ratings` - Access to the command `/plot like purge`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Like.java)

### DISLIKE

Dislike a plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] dislike [next | purge]`

**Permissions:**

_Primary:_

* `plots.dislike` - Access to the command `/plot dislike`

_Secondary:_

* `plots.admin.command.purge.ratings` - Access to the command `/plot dislike purge`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Dislike.java)

### RATE

Rate the plot.

The first plot location argument is optional. Alternatively, it refers to the plot on which the user is currently located.

**Usage:**
`/plot [[world;]X;Z] rate [# | next | purge]`

**Aliases:**
`[ rt ]`

**Permissions:**

_Primary:_

* `plots.rate` - Access to the command `/plot rate`

_Secondary:_

* `plots.admin.command.purge.ratings` - Access to the command `/plot rate purge`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Rate.java)

---

## Administration

### PLUGIN

Show plugin information, such as the version and the commit it was built from.

**Usage:**
`/plot plugin`

**Aliases:**
`[ version ]`

**Permissions:**
`plots.use` - Access to the command `/plot plugin`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/PluginCmd.java)

### TEMPLATE

Create or use a world template.

**Usage:**

_Primary:_

* `/plot template [import | export] <world> <template>`

_Secondary:_

* `/plot template <import | export> <world> [template]`
* `/plot template export <world>`
* `/plot template import <world> <template>`

**Permissions:**

_Primary:_

* `plots.admin` - Access to the command `/plot template`

_Secondary:_

* `plots.template.import` - Shows `import` in the tab completion
* `plots.template.export` - Shows `export` in the tab completion
* `plots.template` - Shows player names in the tab completion

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Template.java)

### SETUP

Setup wizard for plot worlds.

**Usage:**
`/plot setup`

**Aliases:**
`[ create ]`

**Permissions:**
`plots.admin.command.setup`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Setup.java)

### AREA

Create a new Plot-Area.

**Usage:**

_Primary:_

* `/plot area <create | info | list | tp | regen>`

_Secondary:_

* `/plot area create [world[:id]] [<modifier>=<value>]...`
* `/plot area info [area]`
* `/plot area single <name>`
* `/plot area list [#]`
* `/plot area tp [area]`
* `/plot area regen`

**Aliases:**
`[ world ]`

**Permissions:**

* `plots.area` - Access to the command `/plot area`
* `plots.area.create` - Access to the commands `/plot area create` and `/plot area single`
* `plots.area.info` - Access to the command `/plot area info`
* `plots.area.list` - Access to the command `/plot area list`
* `plots.area.tp` - Access to the command `/plot area tp`
* `plots.area.regen` - Access to the command `/plot area regen`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Area.java)

### CREATEROADSCHEMATIC

Add a road schematic to your world using the roads around your current plot.

**Usage:**
`/plot createroadschematic`

**Aliases:**
`[ crs ]`

**Permissions:**

* `plots.createroadschematic` - Access to the command `/plot createroadschematic`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/CreateRoadSchematic.java)

### REGENALLROADS

Regenerate all roads in the map using the set road schematic.

**Usage:**
`/plot regenallroads <world> [height]`

**Aliases:**
`[ rgar ]`

**Permissions:**

* `plots.regenallroads` - Access to the command `/plot regenallroads`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/RegenAllRoads.java)

### PURGE

Purge all plots for a world.

**Usage:**
`/plot purge world:<world> area:<area> id:<id> owner:<owner> shared:<shared> unknown:[true|false] clear:[true|false]`

**Permissions:**

* `plots.admin` - Access to the command `/plot purge`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Purge.java)

### RELOAD

Reload translations and world settings.

**Usage:**
`/plot reload`

**Aliases:**
`[ rl ]`

**Permissions:**
`plots.admin.command.reload` - Access to the command `/plot reload`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Reload.java)

### DATABASE

Convert or backup storage.

**Usage:**
`/plot database [area] <sqlite | mysql | import>`

**Aliases:**
`[ convert ]`

**Permissions:**
`plots.database` - Access to the command `/plot database`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/DatabaseCommand.java)

### CONDENSE

Condense a plot world.

**Usage:**
`/plot condense <area> <start | stop | info> [radius]`

**Permissions:**
`plots.admin` - Access to the command `/plot condense`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Condense.java)

### TRIM

Delete unmodified portions of your plot world.

**Usage:**
`/plot trim <world> [regenerate]`

**Permissions:**
`plots.admin` - Access to the command `/plot trim`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Trim.java)

### CLUSTER

Manage a plot cluster.

**Usage:**

_Primary:_

* `/plot cluster`

_Secondary:_

* `/plot cluster list`
* `/plot cluster info [name]`
* `/plot cluster create <name> <id-bot> <id-top>`
* `/plot cluster delete [name]`
* `/plot cluster resize <pos1> <pos2>`
* `/plot cluster invite <player>`
* `/plot cluster kick <player>`
* `/plot cluster leave [name]`
* `/plot cluster members <add | remove> <player>`
* `/plot cluster tp <name>`
* `/plot cluster sethome`

**Aliases:**
`[ clusters ]`

**Permissions:**

_Primary:_

* `plots.cluster` - Access to the command `/plot cluster`

_Secondary:_

* `plots.cluster.<#>` - Limit the amount of clusters a player can have
* `plots.cluster.size.<#>` - Limit the total size of the clusters a player can have
* `plots.cluster.list` - Access to the command `/plot cluster list`
* `plots.cluster.info` - Access to the command `/plot cluster info`
* `plots.cluster.create` - Access to the command `/plot cluster create`
* `plots.cluster.create.other` - Administrative override to create other clusters
* `plots.cluster.delete` - Access to the command `/plot cluster delete`
* `plots.cluster.delete.other` - Administrative override to delete other clusters
* `plots.cluster.resize` - Access to the command `/plot cluster resize`
* `plots.cluster.resize.expand` - Access to make a cluster bigger with `/plot cluster resize`
* `plots.cluster.resize.shrink` - Access to make a cluster smaller with `/plot cluster resize`
* `plots.cluster.resize.other` - Administrative override to resize other clusters
* `plots.cluster.invite` - Access to the command `/plot cluster invite`
* `plots.cluster.invite.other` - Administrative override to invite players to other clusters
* `plots.cluster.kick` - Access to the command `/plot cluster kick`
* `plots.cluster.kick.other` - Administrative override to kick players from other clusters
* `plots.cluster.leave` - Access to the command `/plot cluster leave`
* `plots.cluster.helpers` - Access to the command `/plot cluster members`
* `plots.cluster.tp` - Access to the command `/plot cluster tp`
* `plots.cluster.tp.other` - Administrative override to teleport to other clusters
* `plots.cluster.sethome` - Access to the command `/plot cluster sethome`
* `plots.cluster.sethome.other` - Administrative override to set plot home for other clusters

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Cluster.java)

---

## Debug

### DEBUGSAVETEST

This command will force the recreation of all plots in the database.

**Usage:**
`/plot debugsavetest`

**Permissions:**
`plots.debugsavetest` - Access to the command `/plot debugsavetest`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/DebugSaveTest.java)

### DEBUGLOADTEST

This debug command will force the reload of all plots in the database.

**Usage:**
`/plot debugloadtest`

**Permissions:**
`plots.debugloadtest` - Access to the command `/plot debugloadtest`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/DebugLoadTest.java)

### DEBUGALLOWUNSAFE

Allow unsafe actions until toggled off.

**Usage:**
`/plot debugallowunsafe`

**Aliases:**
`[ debugallowunsafe ]`

**Permissions:**
`plots.debugallowunsafe` - Access to the command `/plot debugallowunsafe`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/DebugAllowUnsafe.java)

### DEBUG

Show debug information.

**Usage:**
`/plot debug [player | uuids | debug-players | entitytypes]`

* `player`: Shows the data stored for you.
* `uuids`: Shows the amount of cached UUIDs.
* `debug-players`: Lists the players in debug mode.
* `entitytypes`: Lists the entity categories and their entities. These are used by flags such as `animal-cap`.

**Permissions:**
`plots.admin` - Access to the command `/plot debug`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/Debug.java)

### DEBUGPASTE

Upload a set of files for debugging and bug-reports with the `settings.yml`, the `worlds.yml`, your `latest.log` and Multiverse's `worlds.yml` (if being used) to `https://athion.net/ISPaster/paste`.

**Usage:**
`/plot debugpaste`

**Aliases:**
`[ dp ]`

**Permissions:**
`plots.debugpaste` - Access to the command `/plot debugpaste`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/DebugPaste.java)

### DEBUGROADREGEN

Regenerate all roads based on the road schematic. Insert "plot" to regenerate it from the plot height, or input "region" with a custom height.

**Usage:**
`/plot debugroadregen <plot | region [height]>`

**Permissions:**
`plots.debugroadregen` - Access to the command `/plot debugroadregen`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/DebugRoadRegen.java)

### DEBUGEXEC

Use multipurpose debug commands.

**Usage:**

_Primary:_

* `/plot debugexec`

_Secondary:_

* `/plot debugexec analyze [threshold]`
* `/plot debugexec calibrate-analysis`
* `/plot debugexec start-expire`
* `/plot debugexec stop-expire`
* `/plot debugexec remove-flag <flag>`
* `/plot debugexec start-rgar <world>`
* `/plot debugexec stop-rgar`

**Aliases:**
`[ exec, $ ]`

**Permissions:**
`plots.admin` - Access to the command `/plot debugexec`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/DebugExec.java)

### DEBUGIMPORTWORLDS

Import existing world folders as plots. This only works with [single plot worlds](customization/single-plot-worlds.md) and can only be used from the console.

{% hint style="warning" %}
Create a backup before using this command. Folders of worlds that aren't loaded are treated as player names if they have up to 16 characters. An unloaded world named `lobby` would be moved and turned into a plot as well.
{% endhint %}

**Usage:**
`/plot debugimportworlds`

**Permissions:**
`plots.admin` - Access to the command `/plot debugimportworlds`

**Source Code:** [here](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/command/DebugImportWorlds.java)

---

## Other permissions

* `plots.admin.area.sudo` - Run commands on another plot of the same plot area by putting its ID in front, e.g. `/plot 1;1 info`
* `plots.worldedit.member` - Allows added players to use WorldEdit on the plot, not only trusted ones
* `plots.chat.color` - Use colors and formatting in the plot chat
* `plots.admin.projectile.road` - Administrative override to shoot projectiles at the road
* `plots.admin.projectile.unowned` - Administrative override to shoot projectiles on unowned plots
* `plots.admin.projectile.other` - Administrative override to shoot projectiles on other people's plots
* `plots.admin.flight` - Administrative override to bypass the `fly` flag
* `plots.admin.command.claim` - Administrative override to claim plots in clusters where the player is not a member
* `plots.admin.pve.<road | unowned | other>` - Administrative override to attack entities
* `plots.admin.pvp.<road | unowned | other>` - Administrative override to attack players
* `plots.admin.interact.blockedcommands` - Access to blocked commands of the `blocked-cmds` flag
* `plots.admin.update.notify` - Receive update notifications from SpigotMC.
* `plots.admin.exit.denied` - Administrative override to leave plots with the `deny-exit` flag.
* `plots.admin.entry.forcefield` - Administrative override to bypass the `forcefield` flag
* `plots.admin.destroy.unowned` - Administrative override to destroy blocks at unowned plots
* `plots.admin.build.unowned` - Administrative override to build blocks at unowned plots
* `plots.admin.destroy.groundlevel` - Administrative override to break the ground level
* `plots.admin.destroy.other` - Administrative override to destroy blocks at other plots
* `plots.admin.destroy.road` - Administrative override to destroy blocks at the road
* `plots.admin.build.road` - Administrative override to place blocks at the road
* `plots.admin.interact.unowned` - Administrative override to interact at unowned plots
* `plots.admin.interact.other` - Administrative override to interact with other plots
* `plots.admin.build.heightlimit` - Administrative override to bypass a custom height limit
