---
description: Configure the Redis connection of ClipboardConnect.
---

# redis.yml

## Introduction

This is the redis connection file for ClipboardConnect.

*Located in:* `/plugins/ClipboardConnect/redis.yml`

## Default

Ref: https://github.com/redisson/redisson/wiki/2.-Configuration#23-common-settings
```yaml
singleServerConfig:
  address: "redis://127.0.0.1:6379"
```