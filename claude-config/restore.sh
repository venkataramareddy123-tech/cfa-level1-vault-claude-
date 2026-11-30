#!/bin/bash
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"; DST="$HOME/.claude"
mkdir -p "$DST/plugins"
cp -R "$SRC/skills" "$SRC/rules" "$DST/"
cp "$SRC/settings.json" "$DST/settings.json"
cp "$SRC/plugins/installed_plugins.json" "$SRC/plugins/known_marketplaces.json" "$DST/plugins/"
echo "Restored Claude skills, rules, settings and plugin list into $DST"
