---
description: Add FAWE as a dependency with Gradle or Maven.
---

# API Usage

## Maven & Gradle Examples

JavaDocs: [https://intellectualsites.github.io/fastasyncworldedit-javadocs/](https://intellectualsites.github.io/fastasyncworldedit-javadocs/)

The WorldEdit documentation widely applies to FAWE too, you can find it here: [https://worldedit.enginehub.org/en/latest/api/index.html](https://worldedit.enginehub.org/en/latest/api/index.html)

For code that uses the features of FAWE, see the [API Examples](api-examples.md).

We suggest that FAWE operations are completed asynchronously. Using FAWE API from the main thread is likely to block the main thread if FAWE is used correctly. `Operations#complete` (and the other `Operations` methods) are blocking, as is `EditSession#close` so anything you want to happen after an edit, place after closing the EditSession with close(), try-with-resources, etc. Always ensure EditSessions are closed before doing anything else, and that you do not reuse EditSessions else changes may not necessarily be flushed to the world.

{% hint style="info" %}
The API requires using Java 21 at development time. Make sure to point your toolchain to Java 21.
{% endhint %}

Add either FAWE Core or FAWE Bukkit to your build script. FAWE Bukkit already includes FAWE Core, so you don't need to declare both. Replace the version of `paper-api` with the one your plugin targets.

### Gradle - FAWE Core

```kotlin
repositories {
    mavenCentral()
    maven("https://repo.papermc.io/repository/maven-public/")
    maven("https://maven.enginehub.org/repo/")
}

dependencies {
    compileOnly("com.fastasyncworldedit:FastAsyncWorldEdit-Core:2.16.3")
}
```

### Gradle - FAWE Bukkit and Core

```kotlin
repositories {
    mavenCentral()
    maven("https://repo.papermc.io/repository/maven-public/")
    maven("https://maven.enginehub.org/repo/")
}

dependencies {
    compileOnly("io.papermc.paper:paper-api:1.21.8-R0.1-SNAPSHOT")
    compileOnly("com.fastasyncworldedit:FastAsyncWorldEdit-Bukkit:2.16.3")
}
```

### Maven - FAWE Core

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
<dependencies>
    <dependency>
        <groupId>com.fastasyncworldedit</groupId>
        <artifactId>FastAsyncWorldEdit-Core</artifactId>
        <version>2.16.3</version>
        <scope>provided</scope>
    </dependency>
</dependencies>
```

### Maven - FAWE Bukkit and Core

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
<dependencies>
    <dependency>
        <groupId>io.papermc.paper</groupId>
        <artifactId>paper-api</artifactId>
        <version>1.21.8-R0.1-SNAPSHOT</version>
        <scope>provided</scope>
    </dependency>
    <dependency>
        <groupId>com.fastasyncworldedit</groupId>
        <artifactId>FastAsyncWorldEdit-Bukkit</artifactId>
        <version>2.16.3</version>
        <scope>provided</scope>
    </dependency>
</dependencies>
```

### Snapshots

Snapshots are published to the Central Portal. Add its repository and use a snapshot version, such as `2.16.4-SNAPSHOT`:

```kotlin
repositories {
    maven("https://central.sonatype.com/repository/maven-snapshots/")
}
```
