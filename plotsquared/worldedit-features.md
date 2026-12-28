---
description: How PlotSquared restricts WorldEdit and FAWE to plots.
---

# WorldEdit & FAWE features

{% hint style="info" %}
If you want to make other aspects of WorldEdit async as well, you could consider installing [FastAsyncWorldEdit](https://modrinth.com/plugin/fastasyncworldedit). You can find all the permissions to allow FAWE in plots [here](https://intellectualsites.gitbook.io/fastasyncworldedit/permission/permissions).
{% endhint %}

PlotSquared offers several options related to WorldEdit. By default, it will do the following if you don't have the bypass permission:

* Restrict WorldEdit to plots
* Block access to potentially harmful WorldEdit commands
* Limit the max iterations with several brushes so people can't crash the server
* Limit the max volume to 50 million

The bypass permission is `plots.worldedit.bypass`. If you have this permission, you can use the `/plot toggle worldedit` command to disable these restrictions.

To further extend these features, PlotSquared comes with a WE processor you can enable:

* Limit max block states and entities with editing (enable chunk-processor)
* Faster and async WorldEdit changes (enable experimental-fast-async-worldedit) (bypass this with `/plot toggle worldedit`)
