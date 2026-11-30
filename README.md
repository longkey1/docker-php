# docker-php

## Published image tags

- `latest` follows the official `php:latest` base image.
- The workflow selects the two newest stable version series from Docker Official Images on each run. The numbered tags follow the latest patch in each selected series.

The workflow rebuilds and publishes these tags to `ghcr.io/longkey1/php` every Sunday at 00:00 JST. Older series drop out of the scheduled rebuilds.

---

auto updated: 2026-11-30T09:14:22+09:00
