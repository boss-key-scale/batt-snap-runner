#!/usr/bin/env sh
set -eu
cfg="${1:-backup.toml}"
while IFS= read -r line; do
  case "$line" in ''|'#'*) continue ;; esac
  printf 'queued %s\n' "$line"
done < "$cfg"
exit 0