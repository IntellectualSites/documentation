---
description: How to read the syntax of FAWE commands and use direction arguments.
---

# Command Syntax

This page explains how to read the syntax of FAWE commands. For all commands and permissions, see [Commands and Permissions](../main-commands-and-permissions.md).

These pages explain selected commands in detail:

* [Basic Commands](basic-commands/basic-commands.md)
* [Selection Commands](selection/selection.md)
* [Administrative Commands](administrative/administrative.md)
* [Navigation Commands](navigation/navigation.md)
* [Analysis Commands](analysis/analysis.md)
* [Geometry Commands](geometry.md)
* [Biome Commands](biomes.md)
* [Nature Commands](nature.md)
* [Schematic Commands](schematics/schematic.md)

## Arguments

The command syntax provides an overview of the valid arguments a command takes. The command syntax is located in the description of all commands.

Example: `//fill <pattern> <radius> [depth] [direction]`

- `<...>` = required argument
- `[...]` = optional argument

## Direction Argument

A lot of commands use a `[direction]` argument. You can choose one of the following directions:

### Cardinal points
- `north` or `n`
- `east` or `e`
- `south` or `s`
- `west` or `w`

### Relative to your position / point of view
- `up` or `u`
- `down` or `d`
- `forward` or `f` = `me` or `m`
- `back` or `b`
- `left` or `l`
- `right` or `r`

(Without your input, the default direction argument `forward` is used.)
