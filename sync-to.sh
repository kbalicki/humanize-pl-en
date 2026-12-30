#!/usr/bin/env bash
# Copies the skill, with its license files, into a directory of skills and shows what changed there.
# Usage: ./sync-to.sh <skills-dir> [--check]
#   <skills-dir>  for example ~/project/.claude/skills
#   --check       only compare: exit code 1 when the copy is missing or different, nothing is written
set -euo pipefail

name=humanize-pl-en
root=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
target=${1:-}
mode=${2:-}

if [ -z "$target" ] || { [ -n "$mode" ] && [ "$mode" != --check ]; }; then
  echo "Usage: $0 <skills-dir> [--check]" >&2
  exit 2
fi
if [ ! -d "$target" ]; then
  echo "No such directory: $target" >&2
  exit 2
fi
dest="$target/$name"
# A link already follows this repository; copying through it would write into the source.
if [ -L "$dest" ]; then
  echo "$dest is a link, there is nothing to copy." >&2
  exit 2
fi

stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
cp -R "$root/skills/$name" "$stage/"
cp "$root/LICENSE" "$root/NOTICE" "$stage/$name/"

if diff -rN "$dest" "$stage/$name"; then
  echo "Up to date: $dest"
  exit 0
fi
if [ "$mode" = --check ]; then
  echo "Different: $dest" >&2
  exit 1
fi
# Files that are only in the copy are kept and listed: they may be the project's own.
mkdir -p "$dest"
cp -R "$stage/$name/." "$dest/"
extra=$(cd "$dest" && find . -type f | while read -r f; do [ -e "$stage/$name/$f" ] || echo "$f"; done)
[ -z "$extra" ] || printf 'Only in the copy, left as they are:\n%s\n' "$extra"
echo "Updated: $dest"
