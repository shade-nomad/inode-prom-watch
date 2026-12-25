#!/usr/bin/env sh
set -eu
cfg="${1:?missing toml}"
awk -F'"' '/^mount/ {print $2}' "$cfg" | while IFS= read -r mp; do
  pct=$(df -Pi "$mp" | awk 'NR==2 {gsub(/%/,"",$5); print $5}')
  printf 'fs_inode_used_percent{mount="%s"} %s\n' "$mp" "$pct"
done