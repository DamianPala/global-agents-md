#!/usr/bin/env bash
# Build a throwaway home directory for one test run of the global-agents-md skill.
set -euo pipefail

usage() {
    echo "usage: make-home.sh <target-dir> [--empty]" >&2
}

die() {
    echo "make-home.sh: $1" >&2
    exit "$2"
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
    usage 2>&1
    exit 0
fi
if [[ $# -lt 1 || $# -gt 2 || "$1" == -* ]]; then
    usage
    exit 2
fi

target="$1"
mode="default"
if [[ $# -eq 2 ]]; then
    if [[ "$2" != "--empty" ]]; then
        usage
        exit 2
    fi
    mode="empty"
fi

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fixture="$script_dir/fixture/AGENTS.md"

if [[ -e "$target" && ! -d "$target" ]]; then
    die "$target exists and is not a directory; pick a new path" 2
fi
if [[ -d "$target" && -n "$(ls -A "$target")" ]]; then
    die "$target exists and is not empty; pick a new or empty directory" 2
fi
if [[ "$mode" == "default" && ! -f "$fixture" ]]; then
    die "fixture not found at $fixture" 1
fi

mkdir -p "$target"
home="$(cd "$target" && pwd)"

if [[ "$mode" == "empty" ]]; then
    mkdir -p "$home/.codex"
else
    mkdir -p "$home/.agents" "$home/.claude" "$home/.codex" "$home/.grok" "$home/.gemini/config"
    cp "$fixture" "$home/.agents/AGENTS.md"
    printf '%s\n' '@~/.agents/AGENTS.md' >"$home/.claude/CLAUDE.md"
    ln -s ../.agents/AGENTS.md "$home/.codex/AGENTS.md"
fi

echo "$home"
