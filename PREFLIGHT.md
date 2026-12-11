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
