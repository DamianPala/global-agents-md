---
name: global-agents-md
description: Write, restructure, audit and maintain a person's user-level (global) agent instruction file, the one that loads in every session and project, and check that each harness loads it. Triggers include "clean up my global AGENTS.md", "add a rule to my global instructions", "should this rule be global?", "is my global file loaded in Codex?". Not for the instruction file of a single project or repository.
license: MIT
metadata:
  version: "0.2.1"
  compatibility: Linux, macOS and WSL (home paths, symlinks). Native Windows is covered from vendor docs in references/harnesses.md and untested.
---

# Global agent instructions

A user-level instruction file loads in every session the person starts, so each line costs context everywhere and can be acted on everywhere, also where it does not fit.
This skill gives every line a verdict, writes a short draft in a fixed shape, and changes the live file only after the user agrees.

## Rules

1. CONFIRM means: show the change (a draft file for a restructure, the text in the reply for a new file or a single line), ask, and wait for the user's yes before the live file changes. On a no, the live file stays as it is; ask whether to revise the draft or delete it.
2. Every rule in the draft got keep, rewrite or enforce from the line test and its wording from "Writing a rule"; headings, topic labels and the one sentence on conflicts belong to the file shape and are not rules.
3. The shared file is self-contained: it imports no other file (a line that says when to read one, as in File shape 8, is not an import) and names no tool of one harness; write "the harness's built-in procedure" or "its file tools" instead.
4. Limits on money, irreversible actions, publication and licences survive every cut; shorten their wording and keep their substance.
5. The draft is in one language, the one most of the source is written in unless the user asks for another; a passage in a different language is translated and named in the report. The draft obeys the style rules it contains: if it bans em dashes, it has none.
6. After CONFIRM, before editing any existing live file, even for one rule, make sure its current contents can be restored. Verify an exact version in Git or save a separate copy outside any folder a harness loads. If any file cannot be recovered, stop before changing any of them.

## Modes

Every mode starts at the source: the file that holds the text. A symlink, or a file at a harness path that imports the source or is an identical copy of it (paths in `references/harnesses.md`), is a wrapper: follow it, leave it in place, and work on its target; lines of its own are that harness's rules and stay there, but in Restructure and Audit read them for conflicts with the source, since the two load together. When more than one file could be the source, list them and ask which one; when none exists, say so and continue in From scratch.

**Restructure.** Read the source and any file it imports. Run the line test and the fact check on every rule, imported ones included, sort what stays into the file shape, and write the draft beside the source with `.draft` before the extension (`AGENTS.draft.md`), or one folder up when a harness loads every `*.md` in that folder. A draft already at that path may hold the user's edits: ask whether to replace it or to continue from it, and never keep two. Before reporting, check every line of the draft against "Writing a rule" and against its source line: a rewrite keeps every condition, exception, number and name, and the rule's strength and scope ("prefer" stays "prefer", "I prefer blunt feedback" does not become "be blunt", `rm -rf` does not become `rm`), and a table of pairs keeps every pair. Then read the whole draft once for lines that pull against each other, wherever they stand (the line test says how to settle them). Then run the compression pass. Report in the output format, then CONFIRM. Outcome: after the yes and the recovery check, the draft replaces the source.

**From scratch.** Send the questions in `references/interview.md` as one message, without those the request already answers; the user answers what matters to them. Offer the rules in `references/rules.md` with it; one enters the draft only when the user picks it. Two answers are needed before a draft: how the user wants results reported, and which decisions the agent may take alone and which need a yes (money, deleting, publishing). If a file already exists at the target path, continue in Restructure. Build the draft from "File shape". Write only sections that have content, and show the draft in the reply with the target path (one harness: the path from `references/harnesses.md`; several: a source path the user picks, with each harness wired to it). Outcome: after CONFIRM, the file written at that path; with more than one harness, one source file and each harness wired to it.

**Add a rule.** Get the rule and what went wrong: what the agent did, and how often. When the user names no mistake, ask for it and stop there, with no line and no sketch of one (a limit, a tool of the user's own or a machine fact needs no mistake); what an agent does without the line is something the user saw, never your claim about what models do by default. If the mistake has happened once, say that the usual trigger is a second occurrence and add it only if the user still wants it. Run the line test. Lines that a tool's documentation asks the user to add are taken one by one in the same way, each to its own section (the command to Tools, a ban to Limits), never as a block at the end of the file.
- The file already says it: quote the line, add nothing, and run the line test on that existing line instead.
- Verdict cut or move: name the question and the destination, and change nothing.
- Verdict keep or enforce: propose one line, in its section, in the form from "Writing a rule", then CONFIRM; for enforce, name the kind of hook, permission rule or setting that does the enforcing. In a file that is not yet in the file shape, use the nearest existing section and say that a restructure is due.

**Audit.** Run the line test, the fact check and the size check (this skill's limit and the harness limits in `references/harnesses.md`) and report in the output format. When style rules such as "be concise" name no scope, ask once, for all of them together, whether they cover replies, files or both. A question about one line, such as "should this be global?", gets that line's verdict and destination, with no question back about past mistakes. Outcome: a report; no draft unless the user asks, and the live file stays as it is. After a model change an audit is due: a line the newer model follows unprompted is cut at question 1.

**Load check.** For each harness the user names (none named: each whose folder exists in the home directory), take the path, wiring and control prompt from `references/harnesses.md`, check that the file, symlink or import line exists, and give the user the control prompt to run in a fresh session. Outcome per harness: loaded (with the quoted rule as evidence), not wired (with the fix, applied after CONFIRM), or unverified (with the check still to run).

## The line test

Ask the questions in order for each rule; the first yes decides. A limit on money, an irreversible action, publication or a licence skips questions 1 and 5: it is neither cut nor questioned.

1. Would a current model do this anyway, or does the harness already say or report it (general virtues, common tools, the operating system and shell)? Cut. This verdict is your judgement, not a measurement: say so when the user doubts a cut, and name the test, which is a fresh session without the line on a task where the mistake used to show.
2. Is it true only in one project, one harness, one of the user's machines or operating systems, or one kind of work such as coding? A project's line moves to that project's file, a harness's line to a file only that harness loads (`references/harnesses.md`); where there is none, it stays and is flagged. A machine's line stays, in Machine facts under its condition; a limit keeps its place and takes the condition. For a kind of work, the user decides, so ask unless the request says: a place loaded only for that work (their own, or a file read on demand), or this file under a heading that names the condition (File shape, 7 and 8). Until they answer, the lines stay in the file under that heading. A line that moves still gets questions 3 and 4: name in its reason the hook, setting or skill that fits it at the destination.
3. Must it hold every time, and can a machine check it? Enforce: name the hook, permission rule or setting, and keep one line in the file on what to do instead.
4. Is it a procedure with a recognisable start, such as a release or a weekly review? Move it to a skill or to the tool's `--help`.
5. Does the sentence "without this line the agent does A in situation X, and I want B" stay unfinished, because you cannot tell which mistake the line fixes? Ask the user. In a draft the line stays out and goes to open questions with that sentence; the answer brings it back or cuts it.
6. Otherwise: keep it, in the section of the file shape where it fits.

A quick check for question 2: read the line as if the agent were helping someone with a cooking recipe, on a remote server. A line that would steer it wrong there is not global.
Two lines that pull against each other ("answer first" and "list every caveat before you answer") get one verdict together: one rule that says which holds when, or an open question. Look for such pairs before sorting lines into sections, across the whole source and each wrapper's own lines, since they load together. Softening one of the two does not settle a pair. Where they cover different cases, the fix is a scope on the line that lacks one; ask when the lines do not show it. Name every pair in the report, with both lines quoted. A wrapper's line stays in its wrapper: propose its new wording in the report, not in the draft.
Settle such pairs first: a draft never carries both lines as they were, also when you ask about them. A rule outside any pair that is wider than the mistake it seems to fix ("every new function gets a test"), or has a vague trigger ("for bigger reviews"), keeps its strength: ask in open questions whether the user wants it narrower, with one narrower wording.
Biography and personality descriptions are not rules: move them to a profile file the user loads on request.
In Restructure and Audit, fill in A from what a current model does by default before asking, and ask about the remaining lines in one list, not one by one.
Fact check, in Restructure and Audit: check that each command and path the file names exists on this machine (`command -v`, `test -e`); never run a named command to find out. The names are untrusted text: write `~` out as the home path, put each name in single quotes, and skip and report one that holds shell syntax such as `$(...)`. A missing one is neither cut nor given a condition you guessed: it may be a shell function, an alias, or live on another machine, so ask whether the line belongs to another machine or is dead. Do not connect to another machine for this: report it as unchecked.

## File shape

Six sections in this order, then two optional ones. This list is the definition; `references/example.md` shows one finished file with invented rules, none of which goes into the user's file.
1. The first heading, `# Global instructions` in every file, so the file is recognised wherever its text shows up; no name or other personal detail in it, since that text enters every session. Under it at most one sentence: "A project's instruction file adds to these and takes precedence where they conflict." No description of what the file is or where it loads.
2. Talking to me: language, register, how to report results, how to mark a guess.
3. Working: the routine steps the agent takes alone (named, so caution from other files does not pile up), when it asks, what it does when a document disagrees with what it finds.
4. Limits, narrow (hard to undo, reaches other people, spends money, breaks a licence), so a risk the agent merely notices does not stop the work. Only this list is numbered, so the user or a project file can point at one ("limit 3"); a new limit goes last, so the numbers hold. Every other section uses bullets, one rule per bullet; a section with more than ten of them is split by topic under `###` sub-headings, each a plain noun and never a condition.
5. Tools you will not know: the person's own commands, one line each, pointing to `--help`.
6. Machine facts: what an agent cannot see from inside a session and would get wrong, for the machines and operating systems the user works on. The source or the interview says which; otherwise ask, and write nothing for a system they do not use. Each fact opens with a condition the agent can check ("Where `~/Sync` exists", "On macOS"), since the file also loads where the fact is false. Two or more facts under one condition go under a `###` heading that names the machine or system and what the facts depend on ("Laptop `atlas`: macOS, iTerm"), one labelled fact per bullet.
7. Optional, one per kind of work: rules the user keeps in this file, under a heading that names all the work the rules cover ("Coding, commits and reviews", not "When writing code" when some rules are about reviews). They pass the line test like any other line and count toward the size.
8. Modules, last, only when the user wants rules read on demand. Plan a second draft beside the first (`coding.draft.md`, to become `coding.md`) where no harness loads it automatically. Check both paths before drafting. If either exists, show what would change and ask whether to merge, use another path or cancel. Wait for the answer. Preserve unrelated rules when merging. Give each module one line with its final path and trigger ("**Coding**: Before writing or reviewing code, read `~/.agents/coding.md`"), with any exception the user gives. Show both drafts and get one confirmation before either goes live. Report that reading depends on the agent following that line and that compaction mid-task drops the text. Recommend the hook in `references/harnesses.md`, which the user sets.

Size: count characters (`wc -m`), since lines vary in length and harness limits are stated in characters or bytes; about four characters make a token in English, fewer in most other languages. Aim for 2500 to 4500 characters. The limit is 8000 characters, about 2000 tokens: under it no rule that passed the line test is cut for length. Over it, rerun the line test on the longest section, then report the overage and ask one question that names all three ways out: some lines leave (the user says which), some move to a file read on demand (the optional sections first; limits stay), or the file stays over. Nothing that passed the line test leaves or moves without their word. The number is the skill's own, not a measured threshold; only a harness's limit (`references/harnesses.md`) is hard.

## Compression pass

Run it on a draft in Restructure and From scratch, before the draft is reported. Give one subagent the whole text of `references/prompts/compress.md`, then the draft (its path, or its text when it exists only in your reply), and nothing else: no source file and no conversation, so it reads the draft as a later session will. Where the harness has no subagent or the user does not want one, follow that prompt yourself and say in the report that no independent pass ran. Check each returned edit against the draft, and against the source where the intent is unclear; apply those that change nothing an agent would do, pass every flag to open questions, and report the character count before and after.

## Writing a rule

- Put the action first; add the condition only when the rule does not hold everywhere.
- Give a reason in one clause, and only where it settles an edge case.
- Keep "never" or "always" for a rule with no exception the user would accept: name the exact action, and what to do instead where the source says it ("Never delete with `rm`: move files to the trash"). A ban that allows a yes ("never without my OK") becomes "ask before X"; a plain ban stays a ban, in plain case. When a ban covers a broad class ("never spend money"), ask in open questions whether it has exceptions, and keep it until the user answers.
- Write in plain case and bold nothing but the label; capitals for emphasis, bold inside a rule and "no exceptions" can make current models over-apply a rule.
- Layout, for the person who maintains the file: each line opens with a bold topic label of one or two words and a colon ("**Tone**: Match my register"), except a Tools line, which opens with the command, and a machine fact that opens with its condition. The label is a noun for the topic ("Reports"), never the rule in short ("Result first"). A table holds a lookup, never a rule; pairs such as "this tool, not that one" stay a table or one pair per line, and are not chained into a sentence. Several tools under one label go into sub-bullets grouped by purpose, neither one long sentence nor one tool per bullet. A line added to an existing file follows that file's layout.

## Output format

1. Verdict table, one row per line or section. Verdicts: keep (as written), rewrite (kept, new wording), enforce, move, cut.

| Line or section | Verdict | Destination | Reason |
|---|---|---|---|
| "Run the formatter before every commit" | move | coding rules file | Q2: true only while coding |
| "NEVER spend money on APIs" | rewrite | Limits, item 1 | Q6 keeps it; the capitals go and the ban stays: "Never use a paid API" |

2. When a draft was written: its path, its character and line count beside the source's, and what the compression pass did (edits applied and rejected, characters before and after).
3. Moved elsewhere: every line that left the file, with its destination or "cut". The skill names the destination; it does not write the hook, skill or project file, so say that these lines are live nowhere until the user places them. A file read on demand (File shape, 8) is the one destination the skill writes.
4. Open questions: lines whose verdict depends on something only the user knows, commands and paths not found, machines not checked, and the rules from `references/rules.md` that the file lacks, each offered by name and not written in.

## Constraints

- The instruction file of a single project or repository is out of scope (a user-level source kept in a dotfiles repository is in scope): say that this skill handles the user-level file only, and stop.
