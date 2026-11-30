# docker-php

## Overview

Run PHP CLI tooling in a container. The image includes Composer and Phive.

## Image

The image is published to GitHub Container Registry for `linux/amd64` and `linux/arm64`.

```sh
docker pull ghcr.io/longkey1/php:latest
```

## Usage

```sh
docker run --rm ghcr.io/longkey1/php:latest php --version
```

To work with files in the current directory, mount it at `/work` and pass your host user and group IDs so files created by the container are accessible on the host.

```sh
docker run --rm -v "$PWD:/work" -w /work \
  -e LOCAL_UID="$(id -u)" -e LOCAL_GID="$(id -g)" \
  ghcr.io/longkey1/php:latest composer install
```

## Tags and updates

- `latest` follows the official `php:latest` image.
- Numbered tags follow the latest patch in the two newest stable series listed by Docker Official Images.

Scheduled builds run about once a week. When a new stable series appears, it enters the build rotation and the oldest series drops out. After a successful publish, the workflow deletes retired numbered Git branches. Previously published image tags remain available.

See the [published tags](https://github.com/users/longkey1/packages/container/package/php) for current versions and the [build history](https://github.com/longkey1/docker-php/actions/workflows/build_branches.yml) for update results.
