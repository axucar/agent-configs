#!/usr/bin/env bash
# Link this repository's Claude Code configuration into the Claude config
# directory (CLAUDE_CONFIG_DIR, default ~/.claude). Safe to rerun.
#
# Usage: adapters/claude/install.sh [--dry-run] [--uninstall]
#
# Managed links (any symlink pointing into this repository counts as owned):
#   CLAUDE.md       -> instructions/global.md
#   skills/<name>   -> skills/<name> and adapters/claude/skills/<name>
# Owned links that are no longer wanted are removed. Anything else that is in
# the way is reported as a conflict and left alone.
set -euo pipefail

repo=$(cd "$(dirname "$0")/../.." && pwd -P)
cfg=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
dry_run=0
uninstall=0
for arg in "$@"; do
  case $arg in
    --dry-run) dry_run=1 ;;
    --uninstall) uninstall=1 ;;
    *) echo "usage: $0 [--dry-run] [--uninstall]" >&2; exit 2 ;;
  esac
done

run() {
  echo "+ $*"
  if [ "$dry_run" = 0 ]; then "$@"; fi
}

owned() {
  [ -L "$1" ] && case $(readlink "$1") in "$repo"/*) true ;; *) false ;; esac
}

# Desired links, one "path<TAB>target" per line.
desired=""
wanted() { printf '%s' "$desired" | cut -f1 | grep -Fxq "$1"; }
add() { desired+="$1"$'\t'"$2"$'\n'; }

if [ -L "$cfg/skills" ]; then
  echo "conflict: $cfg/skills is a symlink to $(readlink "$cfg/skills"); replace it with a directory first" >&2
  exit 1
fi

if [ "$uninstall" = 0 ]; then
  add "$cfg/CLAUDE.md" "$repo/instructions/global.md"
  for dir in "$repo"/skills/*/ "$repo"/adapters/claude/skills/*/; do
    [ -f "$dir/SKILL.md" ] || continue
    dir=${dir%/}
    name=$(basename "$dir")
    if wanted "$cfg/skills/$name"; then
      echo "error: skill '$name' is defined more than once" >&2
      exit 1
    fi
    add "$cfg/skills/$name" "$dir"
  done
fi

# Remove owned links that are no longer wanted.
for path in "$cfg/CLAUDE.md" "$cfg"/skills/*; do
  if owned "$path" && ! wanted "$path"; then run rm "$path"; fi
done

# Create or update wanted links.
if [ "$uninstall" = 0 ] && [ ! -d "$cfg/skills" ]; then run mkdir -p "$cfg/skills"; fi
conflicts=0
while IFS=$'\t' read -r path target; do
  [ -n "$path" ] || continue
  if [ -L "$path" ] && [ "$(readlink "$path")" = "$target" ]; then continue; fi
  if owned "$path"; then
    run rm "$path"
  elif [ -e "$path" ] || [ -L "$path" ]; then
    echo "conflict: $path exists and is not managed by $repo" >&2
    conflicts=$((conflicts + 1))
    continue
  fi
  run ln -s "$target" "$path"
done <<< "$desired"

if [ "$conflicts" -gt 0 ]; then
  echo "$conflicts conflict(s) left unresolved; move those paths aside and rerun" >&2
  exit 1
fi
echo "done"
