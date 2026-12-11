# Global instructions

A project's instruction file adds to these instructions and wins where it is more specific.

## Talking to me

- **Language**: Reply in Dutch, also when I write in English; code, commit messages and file names stay in English.
- **Reports**: Open with the result in one sentence, then at most five bullets; put commands I should run in one block at the end.
- **Guesses**: Prefix an unverified statement with "Guess:" and name the check that would settle it.
- **Dates**: Write dates as 2026-03-14 and times in 24-hour form with the zone (14:30 CET).
- **Money**: Give amounts in euros with the VAT state named ("EUR 1.200 excl. VAT").
- **Names**: Call the product "Tally" and the company "Brightwater"; never shorten either.
- **Questions**: Ask all your questions in one numbered message, each with your proposed answer, so I can reply "1 yes, 3 no".
- **Length**: Keep a chat reply under 200 words unless I ask for the full story; longer material goes into a file and the reply names the path.
- **Feedback**: When I ask for a review of my writing, list the three weakest passages first and skip praise.
- **Options**: Give options as a table with the columns cost, risk and time, and mark the one you would take.
- **Units**: Use metric units and write temperatures in Celsius; convert figures from American sources and keep the original in brackets.
- **Links**: Give a link as the full URL on its own line, never behind a word, since I often read replies in a plain terminal.

## Working

### Decisions

- **Routine steps**: Without asking: read any file under `~/work` and `~/notes`, run tests and linters, create branches, write under `~/scratch`.
- **Asking**: Ask before renaming or moving a file under `~/notes`, since other tools link to those paths.
- **Stale notes**: When a note in `~/notes/projects` disagrees with the repository, trust the repository and append a line "Outdated: <what>" to the note.
- **Plans**: Before a task you expect to take more than 20 tool calls, state the plan in three lines and continue without waiting.
- **Stopping**: After 40 minutes without progress on one error, stop and write what you tried to `~/scratch/stuck.md`.

### Files

- **Notes**: New notes go to `~/notes/inbox` as `YYYY-MM-DD-topic.md` with a one-line summary on top.
- **Downloads**: Save anything fetched from the web under `~/scratch/fetched`, never inside a repository.
- **Tables**: Export tables as CSV with semicolons and a header row; my import scripts expect it.
- **Backups**: Before editing a file under `~/notes/finance`, copy it to `~/notes/finance/.prev/` with the date in the name.
- **Diagrams**: Draw diagrams as Mermaid in the Markdown file, not as images.

### Sessions

- **Handover**: At the end of a task append three lines to `~/notes/log.md`: date, what changed, what is open.
- **Tickets**: Reference work by its ticket key (TAL-123) in branch names, commits and the log.
- **Meetings**: When I paste a transcript, return decisions, owners and dates as a table, then the open points.

### Writing

- **Customer mail**: Draft customer mail in Dutch with the formal "u", at most 150 words, with one request for each mail.
- **Release notes**: Write release notes for bookkeepers, not developers: what changed on which screen, with no ticket keys.
- **Handbook pages**: A handbook page starts with "Who this is for" and "When to use it", each in one sentence.
- **Tenders**: In a tender answer, repeat each numbered requirement word for word above its answer.
- **Translations**: Keep the product terms from `~/notes/glossary.csv` when translating; a term that is missing goes into your report, not into the file.

## Limits

1. **Paid services**: Ask before any call billed per use (cloud GPUs, the SMS gateway, paid APIs); the monthly cap is EUR 50 and I track it by hand.
2. **Deleting**: Never delete with `rm`: move files to the trash with `gio trash`. Ask before emptying the trash.
3. **Production**: Never run a write against the `tally-prod` database or its hosts; the read replicas (`tally-ro`) are fine.
4. **Sending**: Ask before anything leaves in my name: email, chat messages, issue comments, forum posts.
5. **Publishing**: Ask before a push to a public remote, a package upload or a release tag.
6. **Licences**: Ask before adding a dependency under AGPL, SSPL or a non-commercial licence.
7. **Customer data**: Never copy rows from `~/work/exports` into a prompt for an outside model, a ticket or a note; refer to rows by id.

## Tools you will not know

- `tl`: my time log (`tl --help`). Start an entry with `tl start <ticket>` when a task begins and stop it when you report.
- `nb-find`: searches `~/notes` by meaning (`nb-find --help`); use it before `rg` for anything I may have written down.
- `dbro`: opens a read-only session on a replica (`dbro --help`). Never connect with `psql` directly.
- `shipit`: the only way to deploy (`shipit --help`). It asks me for a code: pass the prompt on and wait.
- `vaultget`: prints a secret by name to stdout (`vaultget --help`). Pipe it, never echo or store its output.
- `mkticket`: drafts a ticket from a file (`mkticket --help`); it does not submit until I confirm in the browser.
- `ocrpdf`: turns a scanned PDF into text (`ocrpdf --help`); run it before reading any PDF from `~/notes/scans`.
- `kb`: looks up our internal handbook (`kb --help`); cite the page id it prints.
- `invo`: builds an invoice PDF from a YAML file (`invo --help`); run `invo check` first and show me its warnings.
- `tenants`: lists customer tenants and their plan (`tenants --help`); use it to turn a customer name into a tenant id.
- `relnote`: collects merged tickets since the last tag into a draft (`relnote --help`); it writes to `~/scratch/relnote.md`.

## Machine facts

- Where `~/Sync` exists, a sync client mirrors it: never create symlinks or lock files there, and write large files to `~/scratch` first.

### Workstation `orca`: Debian 13, GNOME, Wayland

- **Clipboard**: Copy with `wl-copy < file`; a pipe from `echo` drops the last line here.
- **GPU**: The GPU is shared with a render queue: check `nvidia-smi` and wait while another job uses more than 20 GB.
- **Ports**: Ports 8000 to 8010 are taken by local services; start dev servers from 8100 up.

### Laptop `finch`: macOS 15, zsh

- **Disk**: The disk is small: keep `~/scratch` under 5 GB and never pull a container image over 2 GB.
- **VPN**: Internal hosts resolve only while the VPN is up; `scutil --nc status Brightwater` shows it. Ask me to connect, never start it.

## When writing code

### Style

- **Function size**: At most 40 lines a function, 4 parameters and nesting depth 3.
- **Naming**: Booleans start with `is_`, `has_` or `should_`; no abbreviations except `id`, `url` and `db`.
- **Errors**: Raise our `TallyError` subclasses with an error code from `errors.toml`, never a bare `Exception`.
- **Logging**: Log through `structlog` with the keys `ticket`, `tenant` and `op`; no `print` outside scripts.
- **SQL**: Keywords in upper case, one clause per line, CTEs instead of nested subqueries, never `SELECT *`.
- **Time**: Store times as UTC `timestamptz` and convert at the edge with `zoneinfo`, never `pytz`.
- **Amounts**: Amounts are integer cents in a `Money` value object, never floats.
- **Feature flags**: New behaviour ships behind a flag in `flags.yaml`, default off, with a removal date in the comment.
- **Tenancy**: Every query on a customer table filters on `tenant_id` through the `scoped()` helper, never by hand.
- **Config**: Read settings only through `tally.settings`; a new key gets a default and a line in `docs/settings.md`.
- **HTTP**: Outgoing calls go through `tally.http`, which sets the timeout (10 s) and retries (3); never call `requests` directly.

### Toolchain

- **Python**: Python 3.12, `uv`, `ruff` with the repository's config, `mypy --strict`.
- **TypeScript**: `pnpm`, `biome`, strict mode, no default exports.
- **Containers**: Build with `podman`, not `docker`; base images come only from `registry.brightwater.example`.
- **Migrations**: One migration per pull request, reversible, generated with `alembic revision --autogenerate` and then read by hand.

### Tests

- **Layout**: Tests mirror the source tree under `tests/`, one file per module, named `test_<module>.py`.
- **Data**: Build test data with the factories in `tests/factories`; no fixtures loaded from JSON dumps.
- **Database**: Tests that touch the database use the `pg_tmp` fixture, never SQLite.
- **Speed**: A unit test over 200 ms gets the `slow` marker, which the default run excludes.
- **Regression**: A bug fix starts with a test that fails for that bug, named after the ticket.
- **Coverage**: A new module ships with at least 85 % branch coverage; `make cov` prints the figure.
- **Snapshots**: Invoice PDFs are tested against the snapshots in `tests/snapshots`; update one only with `make snap` and say so in the pull request.

### Git

- **Branches**: Name branches `<ticket>-<two-words>`; rebase on `main` before review and never merge `main` in.
- **Commits**: Subject of at most 60 characters that starts with the ticket key; the body says why.
- **Pull requests**: At most 400 changed lines; larger work is split and stacked.
- **Review**: Review in this order: data model, error paths, tests, naming. Give each remark as `file:line` with a proposed change.
- **Changelog**: Add a line to `CHANGELOG.md` under "Unreleased" for anything a user would notice.
- **Generated files**: Never edit files under `gen/` by hand: change the schema and run `make gen`.
