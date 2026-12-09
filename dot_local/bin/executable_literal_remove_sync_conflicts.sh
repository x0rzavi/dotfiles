#!/usr/bin/env bash
set -euo pipefail

dir=${1:-}
[ -n "$dir" ] || {
  echo "Usage: $0 <directory>"
  exit 1
}
[ -d "$dir" ] || {
  echo "Error: Directory '$dir' does not exist"
  exit 1
}

# Scan once; NUL-delimited so any filename is safe
mapfile -d '' -t conflicts < <(
  fd -H -I -a -t f --print0 --glob '*.sync-conflict-*' --search-path "$dir"
)

if [ "${#conflicts[@]}" -eq 0 ]; then
  echo "No sync-conflict files found in: $dir"
  exit 0
fi

echo "Found ${#conflicts[@]} sync-conflict files in: $dir"
echo "Files to be removed:"
printf '%s\n' "${conflicts[@]}"

read -p "Do you want to remove all these files? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
  rm -v -- "${conflicts[@]}"
  echo "Sync-conflict cleanup completed!"
else
  echo "Operation cancelled."
fi
