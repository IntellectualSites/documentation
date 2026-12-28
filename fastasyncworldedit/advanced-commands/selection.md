---
description: Protect a region from your own edits with a global mask.
---

# Excluding a region from edits

## Introduction

In some cases you want to exclude regions because you don't want to edit them, 
for example when the unwanted part is inside another wanted part.
In this example we use the [WorldEditSUI plugin](https://www.spigotmc.org/resources/worldeditsui-visualize-your-selection.60726/) (is optional, but can help to understand each step) to visualize the selections.

{% hint style="info" %}
This example is a cuboid selection with a y height of 1 on a plot, you can use different selection types, heights and also you can use it on a normal world.
{% endhint %}


## Step-by-step Tutorial

1. Select inner region with `//pos1` and `//pos2` or left and right-click interaction while holding the `//wand` item.
![excludeRegionsGmask.png](images/excludeRegionsGmask.png)


2. Add a gmask containing your selection with `//gmask !#region`
![excludeRegionsGmask2.png](images/excludeRegionsGmask2.png)


3. Select outer region using the same commands as in ``1.`` (or outset/expand/move etc.)
![excludeRegionsGmask3.png](images/excludeRegionsGmask3.png)


4. Run the command of your choice and the inner region will not be affected, in this example we used ``//set stone``
![excludeRegionsGmask4.png](images/excludeRegionsGmask4.png)


5. Remove the gmask with `//gmask` when you are done. Otherwise, the inner region stays excluded from all your following edits.

## How it works

[`#region`](https://worldedit.enginehub.org/en/latest/usage/general/masks/#region-masks) matches all blocks inside your selection, and the `!` in front of it inverts the mask. As a [global mask](https://worldedit.enginehub.org/en/latest/usage/general/masks/), `!#region` only allows edits outside the selection.

The mask remembers the selection you had when you ran `//gmask !#region`. That is why you can select the outer region afterwards without changing what is excluded.
