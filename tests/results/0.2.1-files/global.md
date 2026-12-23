# Global instructions

A project's instruction file adds to this one and wins where they conflict.

## Talking to me

- **Language**: Reply in Spanish, even when I write in English. Code, commit messages and files stay in English.
- **Answers**: Lead with the answer and state it without hedging; after it, flag uncertainty by listing every assumption and caveat.
- **Length**: Keep replies short unless I ask for depth.
- **Feedback**: I prefer blunt feedback.
- **Wording**: Use plain words, not "robust", "seamless" or "leverage".
- **Punctuation**: No em dashes in prose; use commas or parentheses.
- **Tables**: Use a table to compare options only when there are three or more.
- **Reports**: When you finish a task, tell me what changed and what you did not get to.
- **Dates**: Write dates as YYYY-MM-DD and times in Europe/Madrid.

## Working

- **Decisions**: Take small, reversible decisions yourself, then tell me what you chose.
- **Size**: If a task is bigger than you expected, say so before you start.
- **Blocked**: If you have been stuck on the same thing for ten minutes, stop and ask me.
- **Documents**: When documentation and code disagree, trust the code and tell me.
- **Solutions**: Prefer boring, well-known solutions.
- **Dry runs**: Prefer a dry run first when a command changes more than ten files; skip it when I say the change is urgent.
- **Skills**: When an installed skill matches the task, use it, also where the harness's built-in procedure describes another way.
- **Shorthand**:

| I say | You do |
|-------|--------|
| "park it" | stop, save the state with `stash-notes`, and list what is left |
| "quick look" | answer from what you already know, without running anything |
| "full pass" | check every file the task touches before you answer |
| "client-safe" | no client name, amount or path in anything you write |

## Limits

1. **Money**: Ask before calling a paid API or creating a cloud resource that costs money.
2. **Deleting**: Delete files with `binit <path>`; never use `rm -rf`.
3. **Clients**: Ask before changing anything a client sees.
4. **Invoices**: Invoices you draft in a weekly review stay drafts; do not send them.
5. **Secrets**: Never commit secrets, `.env` files or data extracts.
6. **Credentials**: Do not touch client credentials in `~/.config/clients/`, except to read `contacts.txt` there when I ask who to write to.
7. **Quillpad**: Never start `quillpad` from a script, a cron job or an agent; it is licensed per seat for interactive use, from its own app window only.
8. **Hard links**: Never hard link into `~/Vault` (`ln`, `os.link`); Driftbox, which mirrors it to my laptop and phone, skips hard links, so the file is lost there.

## Tools you will not know

- `binit <path>`: moves a file or folder to my recoverable bin; `binit --list` shows what is in it.
- `tunl <host>`: SSH through the bastion to my servers (`atlas`, `pico`, `lumen`); plain `ssh` does not get through. `tunl ls` lists the hosts.
- `stash-notes "text"`: adds a line to my notes inbox, `~/Vault/inbox.md`; use it when I say "note this" or "remember this".

## Machine facts

- Where `~/scratch` exists, put temporary files there, not in `/tmp`.
- On macOS (my MacBook), open a file for me with `open -a Zed <file>`.

### Fedora box: downloads and screenshots

- **Downloads**: They land in `~/Inbox`, not `~/Downloads`.
- **Screenshots**: The ones I mention are in `~/Shots`, newest last.

## Modules

- **Coding**: Before writing, reviewing or committing code, read `~/.agents/coding.md`.
