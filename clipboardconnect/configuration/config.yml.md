---
description: Set the server name and how long clipboards are kept.
---

# config.yml

## Introduction

This is the main settings file for ClipboardConnect.

*Located in:* `/plugins/ClipboardConnect/config.yml`

## Default

```yaml
# The Server Message to announce to other servers
servername: 'Server-A'
# The duration how long the redis will keep a clipboard inside of the memory 
# Examples:
# 6h = 6 Hours
# 1d = 24h
# 7d = 7 Days
# 14d = 2 Weeks
duration: '6h'
```