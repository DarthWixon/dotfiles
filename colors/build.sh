#!/usr/bin/env bash
# Render every *.tmpl file in the repo, replacing {{name}} with the colour
# from everforest.ini, e.g. sway/theme.conf.tmpl -> sway/theme.conf.
set -euo pipefail

# -P resolves symlinks: run as ~/.config/colors/build.sh the logical root
# would be ~/.config, where find won't descend into the linked directories
# and nothing gets rendered.
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT="$(dirname "$DIR")"
SRC="$DIR/everforest.ini"

# Turn `name = #hex` lines into sed substitutions: s/{{name}}/#hex/g
script=$(awk -F'[[:space:]]*=[[:space:]]*' '/^[a-z_0-9]+[[:space:]]*=/ { printf "s/{{%s}}/%s/g\n", $1, $2 }' "$SRC")

find "$ROOT" -name '*.tmpl' -not -path '*/.git/*' | while read -r tmpl; do
    out="${tmpl%.tmpl}"
    sed "$script" "$tmpl" > "$out"
    if grep -q '{{[a-z_0-9]*}}' "$out"; then
        echo "build.sh: unknown colour in $tmpl: $(grep -o '{{[a-z_0-9]*}}' "$out" | sort -u | tr '\n' ' ')" >&2
        exit 1
    fi
done
