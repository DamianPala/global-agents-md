# global-agents-md

An agent skill that writes and maintains your user-level agent instruction file: the one that loads in every session and every project, such as `~/.claude/CLAUDE.md` or `~/.codex/AGENTS.md`.

Every line in that file is paid for in every session and acted on everywhere, even where it does not fit. The skill gives each line a verdict (keep, rewrite, move, cut or enforce) and leaves a short file that holds only what changes how the agent behaves.

Experimental, version 0.2.0.

The same request to clean up the same 148-line global file, on the same model:

| | With the skill | Without it |
|---|---|---|
| Your live file | untouched: a draft beside it, then a question | overwritten at once, no question, no copy |
| Lines left | 45 | 86 |
| Lines with a bare "never", "always" or "must" | 0 | 6 |
| Philosophy section | cut | kept |
| Weekly procedure, one project's build command | moved, each with a destination | kept |

A test run of 2026-12-01 on an invented file ([full comparison](tests/results/0.1.0.md#baseline-t-01-without-the-skill)). To see what a finished file looks like, open [the example](skill/global-agents-md/references/example.md).

## Install

The skill is a plain `SKILL.md` folder with a few reference files, no scripts and no dependencies. Clone the repository, then link or copy `skill/global-agents-md/` into your agent's skills directory, keeping the folder name. Other harnesses keep skills in a directory of their own, named in their docs. For Claude Code:

```bash
git clone https://github.com/DamianPala/global-agents-md
mkdir -p ~/.claude/skills
ln -s "$PWD/global-agents-md/skill/global-agents-md" ~/.claude/skills/global-agents-md
```

Then ask for it in plain words, for example "clean up my global AGENTS.md" or "is my global file loaded in Codex?".

Written for Linux, macOS and WSL. For native Windows the wiring advice comes from vendor docs and was not run there.

## What it does

- Restructures a long global file into a few short sections, with one verdict per line, and reports lines that conflict and commands or paths it cannot find. Enforce means the rule goes to a hook, a permission rule or a setting, and the skill names which.
- Writes a new file from scratch after a short interview. Two answers are needed: how you want results reported, and which decisions the agent may take alone.
- Decides whether a new rule belongs in the global file. First it asks what the agent actually did, then it writes the rule as one line in the right section.
- Audits the file line by line without changing it, with the same report. Conflicts with a harness's own file that imports yours are part of it.
- Checks that each harness loads the file, with a control prompt you run in a fresh session.

It writes a draft first and changes your live file only after you say yes.

## When to use it

Your global file has grown past what you can read in a minute, an agent keeps making the same mistake, you are adding a second harness, or you switched models and want to know which lines still matter.

## What it touches

The skill is instructions only: it has no scripts and makes no network call. So what follows is what it tells your agent to do, not something it can enforce.

Without asking, your agent:

- reads your instruction files, the files they import and the harness folders in your home directory (`~/.claude`, `~/.codex`, `~/.gemini`, `~/.grok`)
- in a restructure or an audit, checks whether the commands and paths your file names exist on this machine; it runs none of them, and the check opens no file and connects to no other machine
- writes a draft beside the source, and a second draft when you ask for a rules file that is read only for one kind of work
- starts one subagent of your harness and gives it the draft text to shorten, so the text goes where the rest of your session goes

Only after your yes, it:

- replaces the live file or creates it (the previous version is kept)
- adds a single rule to it
- wires a harness to the file with a symlink, an import line or a copy

It writes nothing into harness settings.

## What it will not do

- Edit a project's or repository's instruction file.
- Build the hooks, permission rules, settings or skills it suggests. It names where a rule belongs and leaves building it to you.
- Write a personal profile. A biography is not a rule, so it is marked for a separate file that you load on request.

## Docs

- [Evidence behind the skill](docs/research.md): the papers, vendor docs and model opinions the skill is built from, each labelled by how well it is supported.
- [Example finished file](skill/global-agents-md/references/example.md): one complete global file with invented rules.
- [Harness paths, limits and wiring](skill/global-agents-md/references/harnesses.md): where each of four harnesses reads the file, its import syntax and size limit, and the load check. Each fact carries the date it was checked, and harnesses change these between releases.
- [Rules worth offering](skill/global-agents-md/references/rules.md): thirteen optional rules, each with the mistake it prevents and how well it is backed.
- [Test scenarios](tests/scenarios.md) and results for [0.2.0](tests/results/0.2.0.md) and [0.1.0](tests/results/0.1.0.md): fourteen behaviour scenarios, the no-skill baseline, and every recorded round with the harness and model that ran it.

## Contributing

Maintained by one person, best effort, with no promise of a response time. Built with AI coding agents under my direction. Pull requests for bug fixes are welcome. Open an issue first for anything larger.

To report a bug, open an issue with the request you gave, the harness and model, and what the skill did. Remove private lines from any instruction file you paste.

## Security and privacy

The skill holds no code and makes no network call. What your agent sends, the draft text included, goes wherever your harness sends its prompts. Report a security issue privately through "Report a vulnerability" on this repository's Security tab.

## Licence

MIT, see [LICENSE](LICENSE).
