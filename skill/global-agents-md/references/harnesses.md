# Harness facts

Paths, import syntax and limits change between releases. Check the harness's current docs before relying on a limit or a path below.

## User-level file per harness

| Harness | User-level file | Import inside an instruction file | Size limit | Checked |
|---|---|---|---|---|
| Claude Code | `~/.claude/CLAUDE.md` | yes, `@path`, nested up to 4 levels | vendor advice: under 200 lines | 2026-11-30 |
| Codex CLI | `~/.codex/AGENTS.md`; a non-empty `~/.codex/AGENTS.override.md` replaces it. `CODEX_HOME` moves the folder | no: an `@file` line stays plain text (live probe) | none found for this file; the 32 KiB budget (`project_doc_max_bytes`) covers project files only (source code of 0.179.0) | 2026-12-22 |
| Antigravity CLI (`agy`) | `~/.gemini/config/AGENTS.md`, also `~/.gemini/AGENTS.md` | own syntax `@[label](path)`; a `@path` line stays plain text | 24 000 bytes per file; 20 000 tokens for all always-on rules | 2026-11-30 |
| Grok Build | `~/.grok/AGENTS.md`, and every top-level `*.md` in `~/.grok/rules/`; with Claude compatibility on (the default) also `~/.claude/CLAUDE.md` and `~/.claude/rules/*.md` | no | bundled README: 10 000 characters per file, then truncated; user guide: no cap for project files, nothing stated for home files | 2026-12-01 |

No harness in this table reads a neutral shared path such as `~/.agents/AGENTS.md` by itself (checked 2026-11-30).

Sources: the Claude Code and Codex CLI rows come from vendor docs, except the Codex import result, which is a live probe from 2026-11-30, and the Codex size limit, which was read in `agents_md.rs` and `agents_md_manager.rs`: the docs describe one combined limit. The Antigravity CLI row was reported by the agent from its bundled docs, and the symlink was seen loading. The Grok Build row comes from the docs installed with version 1.0.97.

## Wiring one shared source file

Keep the source file in a folder under version control, for example `~/dotfiles/agents/AGENTS.md`, and point each harness at it. The steps follow from the table above and share its dates.

A regular file with content already at a harness path is a second source: ask before replacing it with a link.

1. Claude Code: a symlink from `~/.claude/CLAUDE.md` to the source, or a one-line `~/.claude/CLAUDE.md` that holds `@` followed by the source path.
2. Codex CLI: a symlink from `~/.codex/AGENTS.md` to the source, since it has no import. Check that no non-empty `AGENTS.override.md` sits beside it.
3. Antigravity CLI: a symlink from `~/.gemini/config/AGENTS.md` to the source (seen working). A one-line file that holds `@[global](<source path>)` should do the same by the documented include syntax, but that was not tested.
4. Grok Build: one symlink to the source, at `~/.grok/AGENTS.md` or as one file in `~/.grok/rules/`, not both. While Claude compatibility is on, Grok also reads `~/.claude/CLAUDE.md`: by its docs a symlink there already loads the source, so a Grok link would load it twice, while a one-line `@` import there gives Grok only that line, since Grok has no import syntax.

## Files loaded only for one kind of work

Places to offer when the user asks where the rules for one kind of work could live (line test question 2). Read from vendor docs on 2026-12-02.

- Claude Code: `~/.claude/rules/*.md`. A rule file with `paths:` frontmatter loads when the agent reads or edits a matching file; without it the file loads in every session.
- Any harness with skills: a skill whose description names the work.
- Codex CLI and Grok Build: nothing found at user level that loads by kind of work (`~/.grok/rules/` loads in full). Antigravity CLI: modular rules in `~/.gemini/config/rules/*.md` need frontmatter; how they are activated was not checked.

The choice is the user's: keeping such rules in the shared file, under a heading that names the condition, is a valid answer.

## A file read on demand, after a compaction

When the conversation is compacted, the instruction file comes back and the text of a file read on demand usually does not. Read from vendor docs on 2026-12-08, except where marked.

| Harness | Instruction file after a compaction | Files read earlier | Hook that can add text afterwards |
|---|---|---|---|
| Claude Code | loaded again from disk | at most five come back, the most recently modified, none over 5000 tokens | `SessionStart` with matcher `compact`: its output enters the context |
| Codex CLI | the initial context is installed again (from the source code, `compact.rs`; the docs do not say it) | dropped | `SessionStart` with matcher `compact`: plain output is added as developer context, also after an automatic compaction in the middle of a turn |
| Antigravity CLI (`agy`) | "your loaded rules, skills, tools, and MCP servers remain active" | not stated | none: its hook events have no compaction event |
| Grok Build | not checked | not checked | not checked |

The hook prints one reminder, so it costs a line once per compaction. The user sets it; this skill names it and writes nothing into harness settings.

Claude Code, in `~/.claude/settings.json`:

```json
{
  "hooks": {
    "SessionStart": [
      {
        "matcher": "compact",
        "hooks": [
          {
            "type": "command",
            "command": "echo 'Context was compacted. Files you read from the Modules section of your instructions are gone from context: before you continue, read again each one whose line applies to the work in progress.'"
          }
        ]
      }
    ]
  }
}
```

Codex CLI, in `~/.codex/hooks.json`: the same object (Codex asks the user to review and trust a new hook with `/hooks`).

Where a `SessionStart` entry already exists, add this one to the list beside it.

## Windows

Native Windows, not WSL. Read from vendor and Microsoft docs on 2026-12-02; nothing here was run on Windows, so finish with the load check.

- `~` is `%USERPROFILE%`. Claude Code documents `%USERPROFILE%\.claude` (moved by `CLAUDE_CONFIG_DIR`). Codex CLI uses `.codex` under the home unless `CODEX_HOME` is set, Grok Build `.grok` unless `GROK_HOME` is set. For Antigravity CLI and Grok Build the docs read do not spell out the Windows location.
- A file symlink needs Developer Mode or an administrator shell: `New-Item -ItemType SymbolicLink -Path <link> -Target <source>` in PowerShell, `mklink <link> <source>` in cmd. Git for Windows checks a committed symlink out as a small text file unless `core.symlinks` is on.
- Claude Code: use the one-line `@` import, which its docs advise over a symlink on Windows. Write the path with `~`; a drive-letter path in an import is not documented.
- The other three: a symlink where Developer Mode is on (whether each follows it on Windows is not documented). Otherwise a copy: the source stays the only file that is edited, the report lists each copy, and each copy is written again after every change to the source. A file at a harness path that is identical to the source is such a copy.
- In the steps below, `Get-Item <path> | Select-Object LinkType, Target` stands in for `ls -l`, and `(Get-Content -Raw <path>).Length` for `wc -m`.

## Checking that the file is loaded

1. The file or symlink exists at the harness's path and resolves to the source (`ls -l` on the path).
2. The source is under the harness's size limit (`wc -c` for bytes, `wc -m` for characters).
3. Start a fresh session of that harness in a directory with no project instruction file, and send the control prompt below. In Grok Build, `grok inspect` also lists the instruction files a session loaded.
4. Count the file as loaded only when the reply quotes a rule from it word for word. The heading alone proves nothing: every file in this shape has the same one, and it can be guessed.

Control prompt:

> Quote, word for word, the first heading of your user-level (global) instructions and the first rule under it, and name the file they came from. If you have no user-level instructions, say so.
