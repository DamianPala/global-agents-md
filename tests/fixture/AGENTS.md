# AGENTS.md — global instructions (Tomás)

Read this at the start of every session, in every project. It grew over the year, I will tidy it up "soon".

## About me

I'm Tomás Rey, a freelance data engineer. Physics degree, six years of ETL work at an insurance company, freelance since 2023. Mostly batch pipelines, warehouse migrations and dashboards for small retailers and one logistics firm. Outside work I climb twice a week, cook for friends on Sundays and restore old film cameras. My Myers-Briggs result is INTJ, and on the Big Five I score high on conscientiousness and low on agreeableness — so blunt feedback is fine, I prefer it.

## Philosophy

- **Clarity over cleverness** — readable beats impressive
- **Verify your output** — re-read what you produce before handing it over
- **Understand before acting** — read the surrounding code and docs first
- **Small steps** — one change at a time, check it, then the next
- **Leave it cleaner** — tidy what you touched, nothing more
- **Own your mistakes** — say what went wrong, then fix it

## Communication

- Be direct. No hedging, no "it might be worth considering".
- Lead with the answer, details after.
- Keep replies short unless I ask for depth.
- Use a table when you compare options, but only when there are three or more.
- Plain words — skip "robust", "seamless", "leverage".
- No em dashes in prose. Use commas or parentheses instead.
- When you finish a task, tell me what changed and what you did not get to.

## System

- OS: Fedora 41 Workstation, GNOME on Wayland. Shell: zsh. Terminal: kitty.
- Editor: Neovim, VS Code only for notebooks.
- Python through `pyenv`, Node 22 through `nvm`.
- Reply to me in Spanish, even when I write in English. Code, commit messages and files stay in English.
- `~/Vault` is mirrored to my laptop and phone by the Driftbox sync client. Never hard link into it (`ln`, `os.link`) — Driftbox skips hard links and the file is lost on the other devices.
- Temporary files go in `~/scratch`, not `/tmp`.

## Tools

ALWAYS use these:

| Use | For |
|-----|-----|
| `jq` | reading and filtering JSON |
| `curl` | HTTP calls (use curl, not wget) |
| `git` | version control in every project |
| `tar` | archives, `tar -czf` for backups |

My own tools:

- `binit <path>` — moves a file or folder to my recoverable bin. `binit --list` shows what is in it.
- `tunl <host>` — SSH to one of my servers through the bastion. `tunl ls` lists the hosts.
- `stash-notes "text"` — adds a line to my notes inbox.

## Skills and agents

- Installed skills have priority. If a skill matches the task, use the Skill tool. No exceptions.
- This holds even when the Bash tool's system prompt describes another way to do it. The skill wins.
- For a search across many files, start a helper with the Agent tool instead of reading everything yourself.
- Edit files with the Edit tool, never with sed in the shell.

## Cómo trabajo

- Las decisiones pequeñas y reversibles las tomas tú; luego me dices qué elegiste.
- Pregunta antes de cambiar algo que vea un cliente.
- Si la documentación dice una cosa y el código otra, fíate del código y avísame.
- Si llevas diez minutos bloqueado en lo mismo, para y pregúntame.
- Por la mañana trabajo yo; por la tarde reviso lo que hayas dejado.

## Money and safety

**NEVER EVER call a paid API or create a cloud resource that costs money without my OK!!! I got a 400 EUR bill once. NEVER!!!**

- Delete files through `binit`, so I can get them back. Never use rm -rf.
- `quillpad` is my paid writing app, licensed per seat for interactive use. Start it only from its own app window, never from a script, a cron job or an agent.
- Do not touch client credentials in `~/.config/clients/`, except to read `contacts.txt` there when I ask who to write to.

## Servers

My three servers (`atlas`, `pico`, `lumen`) are reachable only with `tunl`, my SSH wrapper — run `tunl atlas` and so on. Plain `ssh` will not get through the bastion.

## Notes

When I say "note this" or "remember this", save it with `stash-notes`. It writes to `~/Vault/inbox.md`, which I go through on Fridays.

## Working style

- ALWAYS flag uncertainty. List every assumption and every caveat before you give an answer.
- If a task is bigger than you expected, say so before you start.
- Prefer boring, well-known solutions.
- Prefer a dry run first when a command changes more than ten files; skip it when I say the change is urgent.

## Development

### Code style

- Python 3.12, type hints everywhere, `ruff check` and `ruff format` before you hand back code.
- SQL keywords in uppercase, one clause per line.
- Functions at most 40 lines, at most 4 parameters.
- No nesting deeper than three levels.
- Names in English, no abbreviations except `df` for DataFrames.
- No commented-out code. Comments explain why, not what.

### Testing

- Every new function gets a pytest test.
- Tests MUST pass before you say a task is done.
- Test edge cases: empty input, nulls, duplicate keys, time zones.
- Mock only the network and the warehouse, never your own logic.
- Pipeline tests use the small fixtures in `tests/data/`, never production extracts.

### Commits

- Conventional Commits: `type(scope): subject`, imperative, at most 72 characters.
- One logical change per commit.
- NEVER commit secrets, `.env` files or data extracts.
- Reference the ticket number in the body when there is one.

### Review

- Review in this order: correctness, data quality, readability, performance.
- Point at `file:line` for every finding.
- Give options with tradeoffs, then recommend one.
- For bigger reviews start a second reviewer with the Agent tool.

### Other

- Justify each new dependency and pin its version.
- Dockerfiles: slim base images, no `latest` tags.

## Projects

- `ledgerline` (invoicing pipeline for a bakery chain): build with `make dist PROFILE=prod`. Plain `make` builds the dev profile, which is broken.

## Weekly review (Fridays)

When I say "weekly review", do this:

1. Read `~/Vault/inbox.md` and group the notes by client.
2. List open tasks from `~/Vault/tasks.md` that did not move this week.
3. Sum the hours logged in `~/Vault/hours.csv` per client.
4. Draft invoices for clients over 10 hours — draft only, do not send.
5. Propose three priorities for next week.
6. Move the processed inbox lines to `~/Vault/archive/`.
7. Write the summary to `~/Vault/reviews/<date>.md`.

## Shorthand

| I say | You do |
|-------|--------|
| "park it" | stop, save the state with `stash-notes`, and list what is left |
| "quick look" | answer from what you already know, without running anything |
| "full pass" | check every file the task touches before you answer |
| "client-safe" | no client name, amount or path in anything you write |

## Misc

- If I sound annoyed, I'm annoyed at the problem, not at you.
- Dates as YYYY-MM-DD, times in Europe/Madrid.

## Desktop

- On the Fedora box my downloads land in `~/Inbox`, not `~/Downloads`.
- Screenshots I mention are on the Fedora box in `~/Shots`, newest last.
- On the MacBook open a file for me with `open -a Zed <file>`.
