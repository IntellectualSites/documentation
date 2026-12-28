---
description: Read, set and create plot flags.
---

# API Flag Documentation

## Introduction

A plot flag is any property that can be assigned to a plot, that will alter its functionality in some way. Most of these are user assignable in-game, or via configuration files (for plot areas).

Flags are essentially immutable value containers. Changing the value of a flag means replacing the flag instance on the plot. The value must be able to be parsed from a string, and later on serialized into a string.

If you don't have access to the API yet, see [Getting an instance](api-documentation.md#getting-an-instance).

## Querying the state of a flag

If you want to know the current value of a flag on a plot, you can simply write

```java
boolean pvp = plot.getFlag(PvpFlag.class);
```

In this example, we're querying the state of the PvpFlag, which is a `BooleanFlag`, and the method directly returns the value we want to use afterwards.

The value is looked up in this order:

1. The flag set on the plot
2. The flag set for the plot area in the [`worlds.yml`](../configuration/worlds.md)
3. The default value of the flag

You always get a value, never `null`. To find out whether the flag is set on the plot itself, use:

```java
boolean isSet = plot.getFlagContainer().queryLocal(PvpFlag.class) != null;
```

The flags of PlotSquared are in the package [com.plotsquared.core.plot.flag.implementations](https://github.com/IntellectualSites/PlotSquared/tree/main/Core/src/main/java/com/plotsquared/core/plot/flag/implementations). For flags that aren't known at compile time, look them up by name:

```java
PlotFlag<?, ?> flag = GlobalFlagContainer.getInstance().getFlagFromString("pvp");
if (flag != null) {
    Object value = plot.getFlag(flag);
}
```

## Setting and removing a flag on a plot

```java
// With the value as a string, returns false if the value is invalid
plot.setFlag(PvpFlag.class, "true");

// With a flag instance
plot.setFlag(PvpFlag.PVP_TRUE);

// With a value of the correct type
PriceFlag price = GlobalFlagContainer.getInstance().getFlag(PriceFlag.class).createFlagInstance(100D);
plot.setFlag(price);

// Back to the default value
plot.removeFlag(PvpFlag.class);
```

The change is saved to the database and applies to all plots of a merged plot. It doesn't call `PlotFlagAddEvent` or `PlotFlagRemoveEvent`.

## Creating a flag

To create a new flag, extend one of the existing types, or `PlotFlag` if none of them fits.

### Flag types

* [BlockTypeListFlag](https://intellectualsites.github.io/plotsquared-javadocs/core/com/plotsquared/core/plot/flag/types/BlockTypeListFlag.html) (A list of WorldEdit block types and block categories)
* [BooleanFlag](https://intellectualsites.github.io/plotsquared-javadocs/core/com/plotsquared/core/plot/flag/types/BooleanFlag.html) (`true` or `false`)
* [DoubleFlag](https://intellectualsites.github.io/plotsquared-javadocs/core/com/plotsquared/core/plot/flag/types/DoubleFlag.html) (A decimal number)
* [IntegerFlag](https://intellectualsites.github.io/plotsquared-javadocs/core/com/plotsquared/core/plot/flag/types/IntegerFlag.html) (A whole number)
* [ListFlag](https://intellectualsites.github.io/plotsquared-javadocs/core/com/plotsquared/core/plot/flag/types/ListFlag.html) (A list of any type)
* [LongFlag](https://intellectualsites.github.io/plotsquared-javadocs/core/com/plotsquared/core/plot/flag/types/LongFlag.html) (A large whole number)
* [NonNegativeIntegerFlag](https://intellectualsites.github.io/plotsquared-javadocs/core/com/plotsquared/core/plot/flag/types/NonNegativeIntegerFlag.html) (A whole number of zero or higher)
* [NumberFlag](https://intellectualsites.github.io/plotsquared-javadocs/core/com/plotsquared/core/plot/flag/types/NumberFlag.html) (Parent class of all number flags, with a minimum and maximum)
* [StringFlag](https://intellectualsites.github.io/plotsquared-javadocs/core/com/plotsquared/core/plot/flag/types/StringFlag.html) (Any text)
* [TimedFlag](https://intellectualsites.github.io/plotsquared-javadocs/core/com/plotsquared/core/plot/flag/types/TimedFlag.html) (An interval and a value, such as `feed` and `heal`)

### A simple flag

This is a complete flag that can be `true` or `false`:

```java
import com.plotsquared.core.configuration.caption.StaticCaption;
import com.plotsquared.core.plot.flag.types.BooleanFlag;

public class AllowTradeFlag extends BooleanFlag<AllowTradeFlag> {

    public static final AllowTradeFlag ALLOW_TRADE_TRUE = new AllowTradeFlag(true);
    public static final AllowTradeFlag ALLOW_TRADE_FALSE = new AllowTradeFlag(false);

    private AllowTradeFlag(boolean value) {
        super(value, StaticCaption.of("<gray>Set to `true` to allow trading in the plot.</gray>"));
    }

    @Override
    protected AllowTradeFlag flagOf(Boolean value) {
        return value ? ALLOW_TRADE_TRUE : ALLOW_TRADE_FALSE;
    }

}
```

As the values are immutable, it is possible (and encouraged) to re-use flag instances.

After [registering](#registering-a-flag) it, players can use `/plot flag set allow-trade true`, and you can check it in your plugin:

```java
if (!plot.getFlag(AllowTradeFlag.class)) {
    // Trading is not allowed
}
```

### Flag name

The name of a flag is derived from its class name. `Flag` is removed and the remaining words are separated by a hyphen, so `AllowTradeFlag` becomes `allow-trade`.

The name must be unique and can't be longer than 64 characters. It's also used to store the flag, so players lose their values if you rename the class.

### Number flags

Number flags take the minimum and maximum value in their constructor:

```java
import com.plotsquared.core.configuration.caption.StaticCaption;
import com.plotsquared.core.plot.flag.types.IntegerFlag;

public class MaxVisitorsFlag extends IntegerFlag<MaxVisitorsFlag> {

    public static final MaxVisitorsFlag MAX_VISITORS_DEFAULT = new MaxVisitorsFlag(20);

    protected MaxVisitorsFlag(int value) {
        super(value, 1, 100, StaticCaption.of("<gray>Set the maximum number of visitors.</gray>"));
    }

    @Override
    protected MaxVisitorsFlag flagOf(Integer value) {
        return new MaxVisitorsFlag(value);
    }

}
```

### Flags with a custom type

If none of the types fits, extend `PlotFlag`. The first type parameter is the type of the value, which should be immutable, the second one is your flag. This flag holds a duration, such as `1h30m`:

```java
import com.plotsquared.core.configuration.caption.StaticCaption;
import com.plotsquared.core.configuration.caption.TranslatableCaption;
import com.plotsquared.core.plot.flag.FlagParseException;
import com.plotsquared.core.plot.flag.PlotFlag;

import java.time.Duration;
import java.time.format.DateTimeParseException;
import java.util.Collection;
import java.util.List;

public class VisitCooldownFlag extends PlotFlag<Duration, VisitCooldownFlag> {

    public static final VisitCooldownFlag VISIT_COOLDOWN_NONE = new VisitCooldownFlag(Duration.ZERO);

    protected VisitCooldownFlag(Duration value) {
        super(
                value,
                TranslatableCaption.of("flags.flag_category_intervals"),
                StaticCaption.of("<gray>Set how long players have to wait between visits.</gray>")
        );
    }

    @Override
    public VisitCooldownFlag parse(String input) throws FlagParseException {
        try {
            Duration duration = Duration.parse("PT" + input);
            if (!duration.isNegative()) {
                return flagOf(duration);
            }
        } catch (DateTimeParseException ignored) {
            // Handled below
        }
        throw new FlagParseException(this, input, StaticCaption.of("Flag value must be a duration, such as 1h30m."));
    }

    @Override
    public VisitCooldownFlag merge(Duration newValue) {
        return flagOf(getValue().plus(newValue));
    }

    @Override
    public String toString() {
        return getValue().toString().substring("PT".length()).toLowerCase();
    }

    @Override
    public String getExample() {
        return "1h30m";
    }

    @Override
    protected VisitCooldownFlag flagOf(Duration value) {
        return new VisitCooldownFlag(value);
    }

    @Override
    public Collection<String> getTabCompletions() {
        return List.of("30s", "5m", "1h");
    }

    @Override
    public boolean isValuedPermission() {
        return false;
    }

}
```

{% hint style="warning" %}
Creating a `FlagParseException` requires you to [relocate Adventure](api-documentation.md#using-methods-with-adventure-types). You don't need this for the simple flags above, because their parent classes take care of it.
{% endhint %}

These methods define how your flag behaves:

| Method | Purpose |
|---|---|
| `parse(String)` | Returns a new flag with the value of the input. It must *never* return `null`. Throw a `FlagParseException` if the input is invalid, its message is shown to the player. |
| `merge(T)` | Returns a new flag combining the current and a new value, used by `/plot flag add`. If merging isn't supported, return `flagOf(newValue)`. |
| `toString()` | Returns the value as a string. This is what's saved, so `parse` must accept it. |
| `getExample()` | Returns an example value shown to players. |
| `flagOf(T)` | Returns a flag with the given value. |
| `getTabCompletions()` | Optional. Returns suggestions for the value. |
| `isValuedPermission()` | Optional. Whether the permission to set the flag includes the value, see [Permissions](#permissions). |

### Descriptions and categories

The category and description are [captions](api-examples.md#sending-messages). There are two options:

* `StaticCaption.of("...")` is a fixed text in the MiniMessage format.
* `TranslatableCaption.of("myplugin", "flags.description_allow_trade")` is a text server owners can change. You have to [register your messages](api-examples.md#translatable-messages) first.

The category groups flags in `/plot flag list`. You can use the ones from PlotSquared, for example `TranslatableCaption.of("flags.flag_category_boolean")`. They start with `flags.flag_category_` in the [messages_en.json](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/resources/lang/messages_en.json) file, which also contains error messages starting with `flags.flag_error_`.

### Internal flags

If your flag implements `com.plotsquared.core.plot.flag.InternalFlag`, it won't be visible to the user. This allows you to permanently store information that is associated with the plot, using the flag framework:

```java
import com.plotsquared.core.configuration.caption.StaticCaption;
import com.plotsquared.core.plot.flag.InternalFlag;
import com.plotsquared.core.plot.flag.types.StringFlag;

public class ShopIdFlag extends StringFlag<ShopIdFlag> implements InternalFlag {

    public static final ShopIdFlag SHOP_ID_NONE = new ShopIdFlag("");

    protected ShopIdFlag(String value) {
        super(value, StaticCaption.of(""), StaticCaption.of(""));
    }

    @Override
    public ShopIdFlag parse(String input) {
        return flagOf(input);
    }

    @Override
    public ShopIdFlag merge(String newValue) {
        return flagOf(newValue);
    }

    @Override
    public String toString() {
        return getValue();
    }

    @Override
    public String getExample() {
        return "";
    }

    @Override
    protected ShopIdFlag flagOf(String value) {
        return new ShopIdFlag(value);
    }

}
```

If you list the flags of a plot in your plugin, skip internal flags with `plot.getApplicableFlags(true)`.

## Registering a flag

All flags must be registered in the `GlobalFlagContainer`, or else they will not be usable in-game, and `plot.getFlag` throws an `IllegalStateException`. Register your flags in the `onEnable` method of your plugin:

```java
@Override
public void onEnable() {
    GlobalFlagContainer.getInstance().addFlag(AllowTradeFlag.ALLOW_TRADE_FALSE);
    GlobalFlagContainer.getInstance().addFlag(MaxVisitorsFlag.MAX_VISITORS_DEFAULT);
}
```

The instance you register defines the default value, which applies to every plot, so it is necessary to pick an appropriate one.

`GlobalFlagContainer.getInstance()` returns `null` until PlotSquared is enabled. Make sure to [declare the dependency on PlotSquared](api-documentation.md#declaring-the-dependency-on-plotsquared) and don't register flags in `onLoad`.

PlotSquared loads plots before your plugin is enabled. The values of your flags are kept until you register them, and are available on the plots afterwards.

## Permissions

Players need the [permissions for plot flags](../plot-flags.md) to set your flag:

* `plots.set.flag.<name>.<value>`, for example `plots.set.flag.allow-trade.true`
* `plots.set.flag.<name>` if `isValuedPermission()` returns `false`, which is the default for `StringFlag` and `DoubleFlag`

For an `IntegerFlag`, the value in the permission is the highest one the player can set. For a `ListFlag`, the player needs the permission for each entry.
