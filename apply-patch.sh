#!/bin/sh
set -eu

if [ "$#" -ne 2 ] || { [ "$1" != check ] && [ "$1" != apply ]; }; then
  printf 'Usage: %s check|apply /path/to/cherry-studio\n' "$0" >&2
  exit 2
fi

mode=$1
source_dir=$(CDPATH='' cd -- "$2" && pwd -P)
release_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)

if [ "$(git -C "$source_dir" rev-parse --show-toplevel)" != "$source_dir" ]; then
  printf '%s\n' 'Provide the root of an upstream Cherry Studio Git checkout.' >&2
  exit 2
fi

version=$(node -e 'const fs = require("node:fs"); process.stdout.write(JSON.parse(fs.readFileSync(process.argv[1], "utf8")).version)' "$source_dir/package.json")
case "$version" in
  2.2.2|2.2.3) patch_file="$release_dir/patches/v$version.patch" ;;
  *) printf 'Unsupported Cherry Studio version: %s\n' "$version" >&2; exit 2 ;;
esac

git -C "$source_dir" apply --check "$patch_file"
if [ "$mode" = apply ]; then
  git -C "$source_dir" apply "$patch_file"
  printf 'Applied the speed patch to Cherry Studio %s.\n' "$version"
else
  printf 'The speed patch applies cleanly to Cherry Studio %s.\n' "$version"
fi
