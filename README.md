# global-agents-md

An agent skill that audits and rewrites your global `AGENTS.md` or `CLAUDE.md`.

**Beta** · [0.2.1](CHANGELOG.md) · [Try it](#try-it) · [FAQ](#faq) · [Docs](#docs)

You're tired of long answers, so you add a rule to your global `AGENTS.md`.

> Be extremely concise. Skip unnecessary words.

Then you ask your agent to draft an apology email to a customer.

*Payment failed. Fixed now. Sorry.*

The skill asks whether the rule applies only to chat replies or to everything your agent writes.

Two AI models reviewed the skill's writing rules and a sample `AGENTS.md`.
The table shows their ratings after the [first draft](tests/results/0.2.1-files/global.md) was revised using a fictional user's answers.

| [Model reviews](tests/results/0.2.1.md#instruction-file-reviews) | [Revised AGENTS.md](tests/results/0.2.1-files/revised/global.md) | Writing rules |
|---|:---:|:---:|
| Claude Opus 5.6 (Anthropic guidance) | **Very good** | **Very good** |
| GPT-6.3 Astra (OpenAI guidance) | **Very good** | **Very good** |

## Try it

Ask your agent to install the skill.

```text
Install this skill from GitHub
DamianPala/global-agents-md
```

For a read-only report, ask for an audit.

```text
Audit my global AGENTS.md
```

Or ask for a draft.

```text
Restructure my global AGENTS.md
```

The skill tells your agent to show you the draft and ask before replacing your file.

<details>
<summary>Install manually</summary>

Clone [this repository](https://github.com/DamianPala/global-agents-md) and link or copy the [global-agents-md folder](skill/global-agents-md) into your agent's skills directory.
Keep the folder name and everything inside it.

</details>

## What the audit catches

The report explains which rules to keep, rewrite, move, drop or enforce with a tool.
If another file imports your global instructions, the audit checks both files for conflicts.

| In your file | What the skill suggests |
|---|---|
| "NEVER EVER call a paid API or create a cloud resource that costs money without my OK!!! I got a 400 EUR bill once. NEVER!!!" | "Ask before calling a paid API or creating a cloud resource that costs money." |
| "Never use `rm -rf`." | Keep the ban. Use a hook or permission rule to enforce it. |
| A Friday checklist that includes "draft only, do not send" for invoices | Move the checklist to a skill. Keep the rule against sending those drafts in the global file. |
| A missing command, `tunl` | Check whether you still use it on another machine. |
| "Clarity over cleverness" | Drop it. What should the agent actually do differently? |

## What it does

- **Audit.** Find contradictions, missing commands or paths, and rules that belong in one project.
- **Restructure.** Review a draft and a table explaining what changed and why.
- **Start from scratch.** Ask "Help me write my first global AGENTS.md." Only two [questions](skill/global-agents-md/references/interview.md) are required. How should the agent report results? What can it decide on its own?
- **Add a rule.** Ask "My agent keeps running the wrong build command. Should that go in my global instructions?" The skill checks for duplicates and suggests where the rule belongs.
- **Check what loads.** Ask "Are Claude Code and Codex both reading my global instructions?" You get a prompt to run in a fresh session. Look for an exact quote from your file.

## FAQ

### Why use this alongside `/doctor prompt-audit`?

Claude Code's audit focuses on how Claude models interpret your setup.
This skill helps you share one file across agents and offers [13 optional rules](skill/global-agents-md/references/rules.md).

### What can my agent change?

Your agent can save a draft on its own.
The skill tells it to [ask before editing your active file](#what-it-touches), even for a single rule.

### What happens to rules that move?

The report tells you where each rule belongs.
You move project rules yourself.

You can keep coding rules in your global file.
If you'd prefer to load them only for coding tasks, ask for a separate file.

## What it touches

- **Audit.** Reads your instructions and imports. Checks local paths and commands without running them.
- **Drafts.** Your agent can save a draft and share it with a subagent. To opt out, say "Don't use a subagent."
- **Live files.** The skill tells your agent to ask before editing or linking your instructions. It can't enforce approval.

## What it will not do

- Edit a project's instructions or change your agent's settings.
- Build the hooks, permission rules or skills it recommends. The report tells you where each rule belongs.
- Write a personal profile. It flags biographical details for a separate file you can load when needed.

## Docs

- [Sample input](tests/fixture/AGENTS.md), [first draft](tests/results/0.2.1-files/global.md) and [revised file](tests/results/0.2.1-files/revised/global.md) after follow-up questions
- [Example global file](skill/global-agents-md/references/example.md) with fictional rules
- [Setup guide](skill/global-agents-md/references/harnesses.md) with file locations, size limits and a check for each agent
- [Optional rules](skill/global-agents-md/references/rules.md) with the mistake each prevents and the evidence behind it
- [Research](docs/research.md) with sources and the strength of the evidence for each claim
- [Test scenarios](tests/scenarios.md) and results for [0.2.1](tests/results/0.2.1.md), [0.2.0](tests/results/0.2.0.md) and [0.1.0](tests/results/0.1.0.md)
- [A cleanup with and without the skill](tests/results/0.1.0.md#baseline-t-01-without-the-skill)

## Contributing

I maintain this project with help from AI coding agents and can't promise a response time.
Send a pull request for a bug fix or open an issue first for larger changes.

For bug reports, include your prompt, agent, model and what happened, with private details removed.

## Security and privacy

The skill makes no network calls of its own.
Your agent settings determine where prompts and drafts go.
For security issues, use **Report a vulnerability** on the repository's Security tab.

## License

[MIT](LICENSE)
