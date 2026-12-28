---
description: Export plots as schematics to a directory of your choice.
---

# Schematic export

## Step 1: Choosing a directory

The following is the line in the `settings.yml` which corresponds to the schematic export directory. Use an absolute path for a folder outside of the PlotSquared folder. Relative paths start in `plugins/PlotSquared`.
For example: `C:/xampp/htdocs/schematics/` or `C:/wamp/www/schematics` or `C:/minecraft/plugins/PlotSquared/schematics`.

```yaml
paths:
  schematics: "/var/www/schematics"
```

## Step 2: Exporting a schematic

Use the command `/plot schematic save` while standing in a plot to save the plot to a schematic. To export all plots use `/plot schematic exportall` (from console).
