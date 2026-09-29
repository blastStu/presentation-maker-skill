#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf 'Usage: %s [--project PROJECT_DIR]\n' "$(basename "$0")"
  printf 'Install for your user by default, or into a project with --project.\n'
}

skill_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
skill_file="$skill_dir/SKILL.md"

if [[ ! -f "$skill_file" ]]; then
  printf 'Missing skill file: %s\n' "$skill_file" >&2
  exit 1
fi

case "$#" in
  0)
    if [[ -z "${HOME:-}" ]]; then
      printf 'HOME must be set for a user install.\n' >&2
      exit 1
    fi
    install_root="$HOME/.agents/skills"
    ;;
  1)
    if [[ "$1" == '--help' || "$1" == '-h' ]]; then
      usage
      exit 0
    fi
    usage >&2
    exit 2
    ;;
  2)
    if [[ "$1" != '--project' || ! -d "$2" ]]; then
      usage >&2
      exit 2
    fi
    install_root="$(cd "$2" && pwd -P)/.agents/skills"
    ;;
  *)
    usage >&2
    exit 2
    ;;
esac

target_dir="$install_root/presentation-maker-skill"
if [[ -L "$target_dir" || ( -e "$target_dir" && ! -d "$target_dir" ) ]]; then
  printf 'Install target is not a regular directory: %s\n' "$target_dir" >&2
  exit 1
fi

mkdir -p "$target_dir"
cp "$skill_file" "$target_dir/SKILL.md"
printf 'Installed presentation-maker-skill to %s\n' "$target_dir"
