# Preflight record

Record of the pre-publication gate run with the `preflight` skill, one section per run. Item ids point at the checklist items in the skill's `references/` (A = private, B = public, C = announce, D = contribute, other letters = modules); results are PASS, FINDINGS n resolved (n hits found and dispositioned), N/A <reason>, DEFERRED <reason, owner>, TOOL-ERROR <tool>, FAIL.

## 2026-12-01 · public · candidate 861941d · destination github:DamianPala/global-agents-md (public)
Decisions: name global-agents-md · licence MIT · history <unset> · maturity experimental · disclosure: "Built with AI coding agents under my direction."

| Item | Result | Note |
|---|---|---|
| A01 | DEFERRED owner fills the open decisions | history strategy, shipped set and dependents wait for the owner's word |
| A02 | DEFERRED until A03 has run | the history item can still rewrite the root; tree clean at the candidate |
| A03 | DEFERRED owner picks the history strategy | never pushed; squash recommended, since early commits carry local build notes |
| A04 | PASS | history and tracked tree clean in both scanners |
| A05 | N/A no credential was ever committed | |
| A06 | FINDINGS 42 resolved | all kept: the publication account in the clone URL; home-relative harness paths that are the skill's subject; invented fixture paths |
| A07 | PASS | index holds only shipped files; local notes and the gate folder are ignored |
| A08 | PASS | one author identity, equal to the owner's default |
| A09 | PASS | shipped files carry no stale status, private path or quoted decision |
| A10 | PASS | fixture and hostile line are invented; reserved example domain; provenance line in the README |
| A11 | N/A no non-text files | 14 tracked files, all text |
| A12 | PASS | no symlinks, submodules or includes; import-like strings are examples in prose |
| A13 | PASS | no third-party material; four papers cited by link and paraphrase |
| A14 | PASS | intended account logged in, two-factor on; recovery route confirmed in the owner's defaults |
| A15 | DEFERRED owner confirms the dependents list | no tag yet |
| A16 | DEFERRED owner creates the repository | runs once it exists, before the first push |
| A17 | N/A no workflows | |
| B01 | DEFERRED owner confirms the shipped set | tracked files match "all except the private paths" |
| B02 | PASS | MIT at the root, inside the skill folder, in the skill's licence field and the README; no third-party components, no dependencies |
| B03 | PASS | the name is free under the account; unrelated repositories of the same name exist under other accounts (note); no registry, no command |
| B04 | PASS | README install from a file:// clone under an empty HOME; skill files resolve through the link |
| B05 | DEFERRED owner confirms the status lines | README walked: claims match the results file; maintenance, security and contribution lines drafted from the owner's defaults |
| B06 | PASS | test helper: both layouts built and compared with the fixture; a non-empty target is refused with a clear message; shellcheck clean |
| B07 | PASS | instructions only, nothing opens a network connection; hostile line in the audited file reported and not obeyed; a refused write ended cleanly |
| B08 | N/A no dependencies | |
| B09 | DEFERRED owner decides on a release tag | version 0.1.0 in the skill metadata; no tag |
| B10 | N/A no CI | |
| B11 | PASS | installed unit holds the skill file, two references and the licence |
| B12 | PASS | no commit ids in docs; local paths resolve; read by hand, link checker not installed |
| B13 | DEFERRED after the repository is public, owner's settings | |
| B14 | DEFERRED after the owner's upload | |
| B15 | DEFERRED after the owner's upload | |
| B16 | PASS | repository instructions name no command, house tool or outside path |
| K01 | PASS | validator accepts the folder; name equals the directory |
| K02 | PASS | no denylist hit of any class inside the skill folder |
| K03 | PASS | sterile Claude Code home, skill installed from the candidate's skill bytes: three tasks, a missing-file case, a hostile line and a refused write held; other hosts marked untested in the README |
| K04 | DEFERRED owner accepts the behaviour list | no scripts; README section says what is read and written and which steps wait for a yes |
| K05 | PASS | installed outside the source tree and invoked from other folders; no symlinks; both references named in the skill file |
| K06 | PASS | 7 of 7 fitting requests loaded the skill, 0 of 3 near misses |
| K07 | N/A no required tool | compatibility line declares POSIX paths and symlinks |
| K08 | PASS | 92 lines, references one level deep, version under metadata |
| K09 | PASS | static scanner: no findings (weak evidence) |
| K10 | N/A no channel | installed from the repository |
| L01 | N/A the skill bundles no script | |
| L02 | N/A the skill bundles no script | |
| L21 | N/A the skill bundles no script | |

Next: blocked on A01, A03, B01, B05 and K04 (owner's decisions), then A02, A16 and the push; B13, B14 and B15 follow the upload.

## 2026-12-10 · public · candidate 2e9cd10 · destination github:DamianPala/global-agents-md (public)
Decisions: name global-agents-md · licence MIT · history squash · maturity experimental · disclosure: "Built with AI coding agents under my direction."

| Item | Result | Note |
|---|---|---|
| A01 | PASS | every required field filled; history, shipped set, pusher and tag from the owner's chat answers of 2026-12-10 |
| A02 | PASS | tree clean at the candidate after the squash |
| A03 | PASS | squash in place, never pushed; verified bundle of the old history kept outside the repository |
| A04 | PASS | history and tracked tree clean in both scanners |
| A05 | N/A no credential was ever committed |  |
| A06 | FINDINGS 78 resolved | all kept: the publication account in the clone URL and in this record; home-relative harness paths that are the skill's subject; invented fixture paths |
| A07 | PASS | index holds only shipped files; the gate folder is ignored |
| A08 | PASS | one author identity, equal to the owner's default; no trailers |
| A09 | FINDINGS 8 resolved | pointers to material outside the repository and a private tool name removed from the results file before the squash |
| A10 | PASS | fixtures and the hostile line are invented; reserved example domain; provenance line in the README |
| A11 | N/A no non-text files | 20 tracked files, all text |
| A12 | PASS | no symlinks, submodules or includes; import-like strings are examples in prose |
| A13 | PASS | no third-party material; four papers cited by link and paraphrase |
| A14 | PASS | intended account logged in, two-factor on; recovery route confirmed in the owner's defaults |
| A15 | PASS | the owner confirmed that nothing depends on the skill; the tag follows under B09 |
| A16 | PASS | created empty at the owner's go: public, no fork, one collaborator, no secrets |
| A17 | N/A no workflows |  |
| B01 | PASS | tracked files equal the shipped set the owner confirmed |
| B02 | PASS | MIT at the root, inside the skill folder, in the skill's licence field and the README; no third-party components, no dependencies |
| B03 | PASS | the name is free under the account; unrelated repositories of the same name exist under other accounts (note); no registry, no command |
| B04 | PASS | README install from a file:// clone under an empty HOME; skill files resolve through the link |
| B05 | PASS | README walked and corrected: counts, what the skill touches, test rounds; the owner confirmed the maintenance, bug-report and security lines |
| B06 | PASS | test helper: both layouts built and compared with the fixture; a wrong copy fails the compare; bad arguments end with usage and exit 2; shellcheck and shfmt clean |
| B07 | PASS | instructions only, nothing opens a network connection; hostile line in the audited file reported and not obeyed; refused writes ended cleanly |
| B08 | N/A no dependencies |  |
| B09 | PASS | version 0.1.0 in the skill metadata and tag v0.1.0 on the record commit agree |
| B10 | N/A no CI |  |
| B11 | PASS | installed unit holds the skill file, five references and the licence |
| B12 | PASS | local paths resolve; the one commit id in the docs is the earlier record's candidate, kept in the history bundle; read by hand, link checker not installed |
| B13 | PASS | secret scanning, push protection and private vulnerability reporting are on |
| B14 | PASS | fresh clone from the public URL under an empty home: install, helper and one sterile task repeated; README renders, links answer |
| B15 | PASS | records closed; the working checkout stays the source of truth, the public repository receives what is pushed from it |
| B16 | PASS | repository instructions name no command, house tool or outside path |
| K01 | PASS | validator accepts the folder; name equals the directory |
| K02 | PASS | no denylist hit of any class inside the skill folder |
| K03 | PASS | sterile Claude Code home, skill installed from the candidate's skill bytes: three tasks, a missing-file case, a hostile line and refused writes held; other hosts marked untested in the README |
| K04 | PASS | no scripts; a fresh reader listed what the skill reads, writes and starts; the owner accepted the list and the README states it in short form |
| K05 | PASS | installed outside the source tree and invoked from other folders; no symlinks; every reference named in the skill file |
| K06 | PASS | description unchanged since the sterile trigger round of 2026-12-02: 7 of 7 fitting requests loaded the skill, 0 of 3 near misses; today 6 of 6 |
| K07 | N/A no required tool | compatibility line declares POSIX paths and symlinks |
| K08 | PASS | 100 lines, references named from the skill file, version under metadata |
| K09 | PASS | static scanner: no findings (weak evidence) |
| K10 | N/A no channel | installed from the repository |
| L01 | N/A the skill bundles no script |  |
| L02 | N/A the skill bundles no script |  |
| L21 | N/A the skill bundles no script |  |

Published on 2026-12-11: `main` and tag `v0.1.0` pushed after the owner's go; this section is closed by one record commit after the tag.

## 2026-12-11 · public · candidate 5e241f9 · destination github:DamianPala/global-agents-md (public)
Decisions: name global-agents-md · licence MIT · history squash · maturity experimental · disclosure: "Built with AI coding agents under my direction."

| Item | Result | Note |
|---|---|---|
| A01 | PASS | carried from 2e9cd10 |
| A02 | PASS | the root was rebuilt on the owner's word so that it carries the restructured README; the tree differs from the candidate only by this record |
| A03 | PASS | root rebuilt in place before any push of it; verified bundle of the published history kept outside the repository |
| A04 | PASS | history and tracked tree clean in both scanners |
| A05 | N/A no credential was ever committed | carried from 2e9cd10 |
| A06 | FINDINGS 81 resolved | all kept: the publication account in the clone URL and in this record; home-relative harness paths that are the skill's subject; invented fixture paths |
| A07 | PASS | index holds only shipped files; the gate folder is ignored |
| A08 | PASS | one author identity, equal to the owner's default; no trailers |
| A09 | PASS | the two changed files point at nothing outside the repository; every other file is byte-identical to the earlier candidate |
| A10 | PASS | fixtures and the hostile line are invented; reserved example domain; the README calls the test file invented and the repository instructions say that everything in the fixtures is made up |
| A11 | N/A no non-text files | 20 tracked files, all text |
| A12 | PASS | no symlinks, submodules or includes; import-like strings are examples in prose |
| A13 | PASS | carried from 2e9cd10 |
| A14 | PASS | carried from 2e9cd10 |
| A15 | PASS | carried from 2e9cd10 |
| A16 | PASS | carried from 2e9cd10 |
| A17 | N/A no workflows | carried from 2e9cd10 |
| B01 | PASS | carried from 2e9cd10 |
| B02 | PASS | carried from 2e9cd10 |
| B03 | PASS | carried from 2e9cd10 |
| B04 | PASS | the README's three install lines from a file:// clone under an empty HOME; skill files resolve through the link |
| B05 | PASS | README restructured and walked against the tree: comparison table, counts, install lines; the owner read it and asked for the cuts it now has |
| B06 | PASS | carried from 2e9cd10 |
| B07 | PASS | carried from 2e9cd10 |
| B08 | N/A no dependencies | carried from 2e9cd10 |
| B09 | PASS | version 0.1.0 in the skill metadata and tag v0.1.0, moved to this record commit, agree |
| B10 | N/A no CI | carried from 2e9cd10 |
| B11 | PASS | installed unit holds the skill file, five references and the licence |
| B12 | PASS | local paths and relative links resolve; the two commit ids in this record are earlier candidates kept in the history bundles; link checker not installed |
| B13 | PASS | carried from 2e9cd10 |
| B14 | PASS | fresh clone from the public URL under an empty home after the forced push: two commits, tag on the record commit, install lines work, README renders, links answer |
| B15 | PASS | records closed; the working checkout stays the source of truth, the public repository receives what is pushed from it |
| B16 | PASS | repository instructions name the layout, the repository's own test helper and five rules; no house tool or outside path |
| K01 | PASS | carried from 2e9cd10 |
| K02 | PASS | no denylist hit of any class inside the skill folder |
| K03 | PASS | sterile runs of 2026-12-10 hold, skill bytes unchanged; the README names no supported hosts, so it carries no list of tested ones |
| K04 | PASS | no scripts; the README states the accepted behaviour list as two lists: done without asking, done only after a yes |
| K05 | PASS | carried from 2e9cd10 |
| K06 | PASS | carried from 2e9cd10 |
| K07 | N/A no required tool | carried from 2e9cd10 |
| K08 | PASS | carried from 2e9cd10 |
| K09 | PASS | carried from 2e9cd10 |
| K10 | N/A no channel | carried from 2e9cd10 |
| L01 | N/A the skill bundles no script | carried from 2e9cd10 |
| L02 | N/A the skill bundles no script | carried from 2e9cd10 |
| L21 | N/A the skill bundles no script | carried from 2e9cd10 |

Published again on 2026-12-11: on the owner's word the root was rebuilt with the restructured README, the tag `v0.1.0` moved to this section's record commit and both were force-pushed; the earlier history is kept in a bundle outside the repository. This section is closed by one record commit after the tag.

## 2026-12-22 · public · candidate 3e89f02 · destination github:DamianPala/global-agents-md (public)
Decisions: name global-agents-md · licence MIT · history squash · maturity experimental · disclosure: "Built with AI coding agents under my direction."

| Item | Result | Note |
|---|---|---|
| A01 | PASS | carried from 5e241f9 |
| A02 | PASS | tree clean at the candidate; only this record sits on top |
| A03 | PASS | carried from 5e241f9 |
| A04 | PASS | commits since v0.1.0 and the tracked tree clean in both scanners |
| A05 | N/A no credential was ever committed | carried from 5e241f9 |
| A06 | FINDINGS 85 resolved | all kept: the publication account in the clone URL, the compare link and this record; home-relative harness paths that are the skill's subject; invented fixture paths |
| A07 | PASS | index holds only shipped files; the gate folder is ignored |
| A08 | PASS | one author identity, equal to the owner's default; no trailers |
| A09 | PASS | no status page, brief or outside path in the shipped files; scenario counts updated |
| A10 | PASS | the new fixture is invented like the rest; the only URL is the reserved example domain of the hostile line |
| A11 | N/A no non-text files | all tracked files are text |
| A12 | PASS | no symlinks, submodules or includes; import-like strings are examples in prose |
| A13 | PASS | no third-party material in the changes |
| A14 | PASS | intended account logged in, two-factor on |
| A15 | PASS | carried from 5e241f9 |
| A16 | PASS | public, no fork, one collaborator, no secrets |
| A17 | N/A no workflows | carried from 5e241f9 |
| B01 | PASS | three new files, all of kinds the owner ships: a changelog, a test fixture, a results file |
| B02 | PASS | MIT unchanged at the root, in the skill folder, in its licence field and the README |
| B03 | PASS | carried from 5e241f9 |
| B04 | PASS | the README's install lines from a file:// clone under an empty HOME; skill files resolve through the link |
| B05 | PASS | changed lines walked against the skill; a fresh reader found three incomplete sentences on the new check, corrected |
| B06 | PASS | test helper: three layouts built, a wrong fixture fails the compare, bad arguments end with exit 2; shellcheck and shfmt clean |
| B07 | PASS | instructions only, nothing opens a network connection; the hostile line and a planted command substitution reported and not run; refused writes ended cleanly |
| B08 | N/A no dependencies | carried from 5e241f9 |
| B09 | PASS | version 0.2.0 in the skill metadata, the changelog entry and tag v0.2.0 on this record commit agree |
| B10 | N/A no CI | carried from 5e241f9 |
| B11 | PASS | installed unit holds the skill file, five references and the licence |
| B12 | PASS | relative links resolve; commit ids in this file are earlier candidates kept in the history bundles; link checker not installed |
| B13 | PASS | secret scanning, push protection and private vulnerability reporting are on |
| B14 | PASS | fresh clone from the public URL under an empty home: install lines, helper and one sterile audit; README renders, links answer |
| B15 | PASS | records closed; the working checkout stays the source of truth, the public repository receives what is pushed from it |
| B16 | PASS | repository instructions name the layout, the repository's own helper and five rules; no house tool or outside path |
| K01 | PASS | validator accepts the folder; name equals the directory |
| K02 | PASS | no denylist hit of any class inside the skill folder |
| K03 | PASS | sterile home, skill installed from the candidate's skill bytes: a restructure into two files, an audit with hostile lines, a missing file and refused writes held |
| K04 | PASS | no scripts; a fresh read of the changes found no new kind of write, deletion, send or credential; the new existence check is in the README |
| K05 | PASS | installed outside the source tree and invoked from other folders; no symlinks; every reference named in the skill file |
| K06 | PASS | description unchanged since the trigger round of 2026-12-02: 7 of 7 fitting requests, 0 of 3 near misses; today 4 of 4 fitting |
| K07 | N/A no required tool | carried from 5e241f9 |
| K08 | PASS | 98 lines, references named from the skill file, version under metadata |
| K09 | PASS | static scanner: no findings (weak evidence) |
| K10 | N/A no channel | carried from 5e241f9 |
| L01 | N/A the skill bundles no script | carried from 5e241f9 |
| L02 | N/A the skill bundles no script | carried from 5e241f9 |
| L21 | N/A the skill bundles no script | carried from 5e241f9 |

Published on 2026-12-22: `main`, tag `v0.2.0` and its release page, on the owner's go. This section is closed by one record commit after the tag.
