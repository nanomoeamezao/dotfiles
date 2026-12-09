#!/bin/sh
set -eu

shared="$HOME/.config/codex/shared.toml"
link=/etc/codex/config.toml

if [ ! -f "$shared" ]; then
	printf 'Missing shared Codex config: %s\n' "$shared" >&2
	exit 1
fi

if [ -L "$link" ] && [ "$(readlink "$link")" = "$shared" ]; then
	exit 0
fi

sudo mkdir -p /etc/codex
sudo ln -sT --backup=numbered -- "$shared" "$link"
