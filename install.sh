#!/bin/sh
set -eu
dest=${TVDEV_BIN:-$HOME/.local/bin}
mkdir -p "$dest"
cp "$(dirname "$0")/tvdev" "$dest/tvdev"
chmod +x "$dest/tvdev"
printf 'tvdev instalado em %s/tvdev\n' "$dest"
