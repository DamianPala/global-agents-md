# Changelog

## [0.2.1] - 2026-12-23

### Added

- The report asks about rules that are wider than the mistake they fix, or have a vague trigger such as "bigger reviews", and suggests a narrower wording
- A line that moves to another file still gets the hook, setting or skill named that could take it over

### Changed

- The line on project instruction files says that they take precedence in a conflict, whichever file is more specific
- The heading over coding rules also names commits and reviews when it holds rules for them
- In a harness without subagents the agent shortens the draft itself and says so

### Fixed

- Before editing a live file, even for a single rule, the agent checks that it can restore the original
- When a separate rules file or its draft already exists, the agent shows the proposed changes and asks whether to merge, choose another path or cancel
- A plain ban such as "never spend money on APIs" stays a ban and is no longer turned into "ask before"
- Codex CLI: the 32 KiB budget is reported for project files only, an empty `AGENTS.override.md` no longer counts as a replacement, and `CODEX_HOME` is taken into account

## [0.2.0] - 2026-12-22

### Added

- Restructure and Audit check that the commands and paths your file names exist on this machine, without running them; a missing one becomes a question, and other machines are listed as unchecked
- Audit asks once whether style rules that name no scope cover replies, files or both
- The interview for a new file asks on which machine each of your own commands is installed

### Changed

- Conflicting lines are looked for across the whole file, in a harness's own file that imports it, and once more in the finished draft; the report quotes both lines and says how to settle them

[0.2.1]: https://github.com/DamianPala/global-agents-md/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/DamianPala/global-agents-md/compare/v0.1.0...v0.2.0
