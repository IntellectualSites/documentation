# API Documentation

This page covers how to depend on PlotSquared and how to access its API. The other pages build on it:

* [API examples](api-examples.md): Players, locations, plots, members, UUIDs, messages and placeholders
* [Event API](event-api.md): Listen to, modify and cancel what happens to plots
* [Flag API](flag-api.md): Read, set and create plot flags

Further resources:

* Javadocs: [intellectualsites.github.io/plotsquared-javadocs](https://intellectualsites.github.io/plotsquared-javadocs)
* Major upgrade diff: [intellectualsites.github.io/plotsquared-diff](https://intellectualsites.github.io/plotsquared-diff/)

## Maven & Gradle Examples

{% hint style="tip" %}
Gradle is the recommended build tool when working with the PlotSquared API. Ensure the [toolchain](https://docs.gradle.org/current/userguide/toolchains.html) points to Java 21 or higher, Gradle can't resolve the PlotSquared artifacts otherwise.
{% endhint %}

{% hint style="info" %}
The BOM manages the PlotSquared version for you, but it can be behind the latest release. BOM 1.56 provides PlotSquared 7.5.12, for example. If you need something that was added later, specify the version of PlotSquared yourself, such as `com.intellectualsites.plotsquared:plotsquared-core:7.6.1`.
{% endhint %}

### Gradle - PlotSquared Core

If you need to access the Bukkit module of PlotSquared, use the example below instead.

```kotlin
repositories {
    mavenCentral()
    maven("https://repo.papermc.io/repository/maven-public/")
    maven("https://maven.enginehub.org/repo/")
}

dependencies {
    implementation(platform("com.intellectualsites.bom:bom-newest:1.56"))
    compileOnly("io.papermc.paper:paper-api")
    compileOnly("com.sk89q.worldedit:worldedit-bukkit:7.2.20")
    compileOnly("com.intellectualsites.plotsquared:plotsquared-core")
}
```

### Gradle - PlotSquared Core and Bukkit

```kotlin
repositories {
    mavenCentral()
    maven("https://repo.papermc.io/repository/maven-public/")
    maven("https://maven.enginehub.org/repo/")
}

dependencies {
    implementation(platform("com.intellectualsites.bom:bom-newest:1.56"))
    compileOnly("io.papermc.paper:paper-api")
    compileOnly("com.sk89q.worldedit:worldedit-bukkit:7.2.20")
    compileOnly("com.intellectualsites.plotsquared:plotsquared-core")
    compileOnly("com.intellectualsites.plotsquared:plotsquared-bukkit") { isTransitive = false }
}
```

### Maven - PlotSquared Core

```xml
<repositories>
    <repository>
        <id>papermc</id>
        <url>https://repo.papermc.io/repository/maven-public/</url>
    </repository>
    <repository>
        <id>enginehub</id>
        <url>https://maven.enginehub.org/repo/</url>
    </repository>
</repositories>
<dependencyManagement>
    <dependencies>
        <dependency>
            <groupId>com.intellectualsites.bom</groupId>
            <artifactId>bom-newest</artifactId>
            <version>1.56</version>
            <scope>import</scope>
            <type>pom</type>
        </dependency>
    </dependencies>
</dependencyManagement>
<dependencies>
    <dependency>
        <groupId>io.papermc.paper</groupId>
        <artifactId>paper-api</artifactId>
        <scope>provided</scope>
    </dependency>
    <dependency>
        <groupId>com.sk89q.worldedit</groupId>
        <artifactId>worldedit-bukkit</artifactId>
        <version>7.2.20</version>
        <scope>provided</scope>
    </dependency>
    <dependency>
        <groupId>com.intellectualsites.plotsquared</groupId>
        <artifactId>plotsquared-core</artifactId>
        <scope>provided</scope>
    </dependency>
</dependencies>
```

### Maven - PlotSquared Core and Bukkit

```xml
<repositories>
    <repository>
        <id>papermc</id>
        <url>https://repo.papermc.io/repository/maven-public/</url>
    </repository>
    <repository>
        <id>enginehub</id>
        <url>https://maven.enginehub.org/repo/</url>
    </repository>
</repositories>
<dependencyManagement>
    <dependencies>
        <dependency>
            <groupId>com.intellectualsites.bom</groupId>
            <artifactId>bom-newest</artifactId>
            <version>1.56</version>
            <scope>import</scope>
            <type>pom</type>
        </dependency>
    </dependencies>
</dependencyManagement>
<dependencies>
    <dependency>
        <groupId>io.papermc.paper</groupId>
        <artifactId>paper-api</artifactId>
        <scope>provided</scope>
    </dependency>
    <dependency>
        <groupId>com.sk89q.worldedit</groupId>
        <artifactId>worldedit-bukkit</artifactId>
        <version>7.2.20</version>
        <scope>provided</scope>
    </dependency>
    <dependency>
        <groupId>com.intellectualsites.plotsquared</groupId>
        <artifactId>plotsquared-core</artifactId>
        <scope>provided</scope>
    </dependency>
    <dependency>
        <groupId>com.intellectualsites.plotsquared</groupId>
        <artifactId>plotsquared-bukkit</artifactId>
        <scope>provided</scope>
        <exclusions>
            <exclusion>
                <groupId>*</groupId>
                <artifactId>*</artifactId>
            </exclusion>
        </exclusions>
    </dependency>
</dependencies>
```

### Snapshots

Snapshots are published to the Central Portal. Add its repository and use a snapshot version, such as `7.6.2-SNAPSHOT`:

```kotlin
repositories {
    maven("https://central.sonatype.com/repository/maven-snapshots/")
}
```

## Declaring the dependency on PlotSquared

Your plugin has to be enabled after PlotSquared. Add PlotSquared to your `plugin.yml`:

```yaml
depend: [ PlotSquared ]
```

Use `softdepend` instead if your plugin also works without PlotSquared.

If you use a `paper-plugin.yml`, your plugin additionally needs access to the classes of PlotSquared:

```yaml
dependencies:
  server:
    PlotSquared:
      load: BEFORE
      required: true
      join-classpath: true
```

## Getting an instance

`PlotAPI` is the entry point to the API. It holds no state, so you can create it whenever you need it, as long as PlotSquared is enabled. Your `onEnable` method is the right place for it, `onLoad` is too early.

```java
import com.plotsquared.core.PlotAPI;
import org.bukkit.plugin.java.JavaPlugin;

public class MyPlotPlugin extends JavaPlugin {

    private PlotAPI plotAPI;

    @Override
    public void onEnable() {
        // Only required if you use softdepend
        if (!getServer().getPluginManager().isPluginEnabled("PlotSquared")) {
            getLogger().warning("PlotSquared is not enabled, plot features are not available.");
            return;
        }
        this.plotAPI = new PlotAPI();
        getLogger().info("Found " + this.plotAPI.getAllPlots().size() + " claimed plots.");
    }

}
```

Everything that isn't part of `PlotAPI` is accessible through `PlotSquared.get()` and `PlotSquared.platform()`.

{% hint style="warning" %}
If PlotSquared is a soft dependency, keep code that uses its classes in separate classes, and only load them if PlotSquared is enabled. Otherwise, your plugin fails with a `NoClassDefFoundError` on servers without PlotSquared.
{% endhint %}

## Using methods with Adventure types

The PlotSquared plugin contains its own, relocated copy of [Adventure](https://docs.advntr.dev/). The artifact you compile against uses the regular `net.kyori.adventure` package, but the plugin on the server uses `com.plotsquared.core.configuration.adventure`. Calling a method that has an Adventure type in its signature compiles, but fails with a `NoSuchMethodError` on the server.

The most common ones are:

* `PlotPlayer#sendMessage`, `PlotPlayer#sendTitle` and `PlotPlayer#sendActionBar`
* `PlotAPI#sendConsoleMessage`
* `Caption#toComponent`
* The constructor of `FlagParseException`

This also applies if you don't pass any `TagResolver`, because it's still part of the method signature.

To use these methods, relocate Adventure in your plugin the same way. You don't need to include Adventure in your jar.

With the [Shadow](https://gradleup.com/shadow/) Gradle plugin:

```kotlin
tasks.shadowJar {
    relocate("net.kyori.adventure", "com.plotsquared.core.configuration.adventure")
}
```

With the Maven Shade plugin:

```xml
<plugin>
    <groupId>org.apache.maven.plugins</groupId>
    <artifactId>maven-shade-plugin</artifactId>
    <version>3.6.1</version>
    <executions>
        <execution>
            <phase>package</phase>
            <goals>
                <goal>shade</goal>
            </goals>
            <configuration>
                <relocations>
                    <relocation>
                        <pattern>net.kyori.adventure</pattern>
                        <shadedPattern>com.plotsquared.core.configuration.adventure</shadedPattern>
                    </relocation>
                </relocations>
            </configuration>
        </execution>
    </executions>
</plugin>
```

{% hint style="warning" %}
The relocation applies to your entire plugin, so you can't use the Adventure API of Paper, such as `Player#sendMessage(Component)`, in the same jar anymore. If you need it, don't relocate and avoid the methods above. Send messages through the Bukkit player instead, see [Sending messages](api-examples.md#sending-messages).
{% endhint %}

Guice is relocated as well, so `PlotSquared.platform().injector()` isn't usable for third parties. Use the getters of `PlotAPI` and `PlotSquared.platform()` instead.

## Useful classes for PlotSquared

| Class | Use it to |
|---|---|
| [PlotAPI](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/PlotAPI.java) | Access the API and register listeners |
| [Plot](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/plot/Plot.java) | Read and change the owner, members, flags and location of a plot |
| [PlotModificationManager](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/plot/PlotModificationManager.java) | Clear, delete, move, swap and merge plots |
| [PlotArea](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/plot/PlotArea.java) | Get plots by ID and read the settings of a plot area |
| [PlotPlayer](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/player/PlotPlayer.java) | Interact with an online player |
| [Location](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/location/Location.java) | Get the plot or plot area at a location |
| [PlotQuery](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/util/query/PlotQuery.java) | Search, filter and sort plots |
| [FlagContainer](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/plot/flag/FlagContainer.java) | Access the flags of a plot or plot area |
| [SchematicHandler](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/util/SchematicHandler.java) | Load, paste and save schematics |
| [ChunkManager](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/util/ChunkManager.java) | Load and process chunks |
| [UUIDPipeline](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/uuid/UUIDPipeline.java) | Convert between usernames and UUIDs |

## Open source addons

These addons are maintained by us and show how the API is used in practice:

* [HoloPlots](https://github.com/IntellectualSites/HoloPlots): Listens to events to keep holograms up to date
* [Plot2Dynmap](https://github.com/IntellectualSites/Plot2Dynmap): Reads plots and their flags
* [PlotHider](https://github.com/IntellectualSites/PlotHider): Adds a custom flag with translatable messages

{% hint style="tip" %}
If you have made a tutorial, or an addon for PlotSquared, and want us to link it here, please create an issue. We'd really appreciate it!
{% endhint %}

## Terminology

### Plot area

A plot area is any area that PlotSquared will manage/handle. If this is an infinite plot world, the entire world is considered to be a plot area. If you use plot clusters, then only part of the world will be a plot area, and anything outside this area will not be handled by PlotSquared.

See: [PlotAreaManager.java](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/plot/world/PlotAreaManager.java)`#getPlotAreaByString(...)`

### Clusters

Clusters can be created within existing plot areas, or they can be created in a previously non-plot world, which will in turn create its own plot area.

See: [PlotCluster.java](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/plot/PlotCluster.java)

See: [PlotSquared.java](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/PlotSquared.java)

### Road

A road is what separates each plot, and includes the wall around each plot. Attempting to get a plot at this location will return null.

See: [Location.java](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/location/Location.java)`#isPlotRoad(...)`

### Plot

A plot can be claimed or unclaimed. Getting a plot at a location where one isn't claimed will return a new unowned plot object.

See: [PlotArea.java](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/plot/PlotArea.java)`#getPlots(...)`

### Merged plots and base plots

A merged plot consists of several plots, each with its own ID. One of them is the base plot, which represents the entire merged plot. Methods ending with `Abs`, such as `Location#getPlotAbs()`, return the exact plot at a location, while their counterparts, such as `Location#getPlot()`, return the base plot.

See: [Plot.java](https://github.com/IntellectualSites/PlotSquared/blob/main/Core/src/main/java/com/plotsquared/core/plot/Plot.java)`#getBasePlot(...)` and `#getConnectedPlots()`
