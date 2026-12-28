---
description: Install FAWE and learn which region protection plugins it supports.
---

# Installation

## Initial Setup

1. [Download the plugin](https://modrinth.com/plugin/fastasyncworldedit)
2. Put "FastAsyncWorldEdit.jar" into your `plugins` folder
3. Reboot the server and FAWE will generate all necessary files.

{% hint style="info" %}
Current versions of FAWE require Java 21 or higher to run.
{% endhint %}

{% hint style="warning" %}
Do not install WorldEdit! FAWE is a **direct replacement**.
{% endhint %}

## Third Party Plugin Support

### Region Restriction Systems

The following region restriction plugins are supported natively by us. Other third party plugins may not be listed:

* [FactionsUUID](https://www.spigotmc.org/resources/1035)
* [GriefDefender](https://www.spigotmc.org/resources/68900)
* [GriefPrevention](https://www.spigotmc.org/resources/1884)
* [PlotSquared](https://www.spigotmc.org/resources/77506)
* [Towny](https://www.spigotmc.org/resources/72694)
* [WorldGuard](https://dev.bukkit.org/projects/worldguard)

{% hint style="success" %}
This can be disabled in the config or bypassed with the `/wea` command or the `fawe.bypass` permission.
{% endhint %}

### Other Plugins

We also offer an asynchronous version of VoxelSniper that follows the restrictions of FAWE:
[FastAsyncVoxelSniper](https://modrinth.com/plugin/fastasyncvoxelsniper)

## Logging and Rollback

Enable `use-disk` and `use-database` in the `config.yml` to use the built-in FAWE logging / rollback.

{% hint style="success" %}
It is safe to give normal players access to FAWE rollback. To bypass logging use `//fast`.
{% endhint %}
