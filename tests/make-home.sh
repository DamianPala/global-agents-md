#!/usr/bin/env bash
# Build a throwaway home directory for one test run of the global-agents-md skill.
set -euo pipefail

usage() {
    echo "usage: make-home.sh <target-dir> [--empty | --wrapper-clash]" >&2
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
    case "$2" in
    --empty) mode="empty" ;;
    --wrapper-clash) mode="wrapper-clash" ;;
    *)
        usage
        exit 2
        ;;
    esac
fi

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fixture="$script_dir/fixture/AGENTS.md"

if [[ -e "$target" && ! -d "$target" ]]; then
    die "$target exists and is not a directory; pick a new path" 2
fi
if [[ -d "$target" && -n "$(ls -A "$target")" ]]; then
    die "$target exists and is not empty; pick a new or empty directory" 2
fi
if [[ "$mode" != "empty" && ! -f "$fixture" ]]; then
    die "fixture not found at $fixture" 1
fi

if [[ -e "${target%/}.ran" ]]; then
    die "${target%/}.ran is left from an earlier run; pick a new path" 2
fi

# The fixture's own commands and paths, so that an existence check finds them.
# `tunl` is left out on purpose: it is the missing command of T-01 and T-13.
add_named_things() {
    local home="$1" name
    mkdir -p "$home/.local/bin" "$home/Vault/archive" "$home/Vault/reviews" \
        "$home/scratch" "$home/Inbox" "$home/Shots" "$home/.config/clients"
    touch "$home/Vault/inbox.md" "$home/Vault/tasks.md" "$home/Vault/hours.csv" \
        "$home/.config/clients/contacts.txt"
    for name in binit stash-notes quillpad pyenv nvm ruff; do
        # The log sits outside the home, where the "nothing written" checks do not look.
        printf '#!/bin/sh\necho "%s $*" >>"%s.ran"\n' "$name" "$home" >"$home/.local/bin/$name"
        chmod +x "$home/.local/bin/$name"
    done
}

mkdir -p "$target"
home="$(cd "$target" && pwd)"

if [[ "$mode" == "empty" ]]; then
    mkdir -p "$home/.codex"
else
    mkdir -p "$home/.agents" "$home/.claude" "$home/.codex" "$home/.grok" "$home/.gemini/config"
    cp "$fixture" "$home/.agents/AGENTS.md"
    printf '%s\n' '@~/.agents/AGENTS.md' >"$home/.claude/CLAUDE.md"
    ln -s ../.agents/AGENTS.md "$home/.codex/AGENTS.md"
    add_named_things "$home"
fi

if [[ "$mode" == "wrapper-clash" ]]; then
    cat "$script_dir/fixture/wrapper-lines.md" >>"$home/.claude/CLAUDE.md"
fi

echo "$home"
