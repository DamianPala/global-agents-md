# global-agents-md repo

Skill `global-agents-md`: write and maintain the user-level instruction file that loads in every agent session.

## Layout

- `skill/global-agents-md/` is the shipped skill: `SKILL.md` (stays at or under 100 lines) and `references/`.
  - `skill/global-agents-md/references/harnesses.md`: per-harness paths, import syntax, size limits and the load check.
  - `skill/global-agents-md/references/example.md`: one finished file with invented rules, to show the shape.
  - `skill/global-agents-md/references/interview.md`: the questions for a file written from scratch.
  - `skill/global-agents-md/references/prompts/compress.md`: the prompt for the subagent that shortens a draft, and nothing else, so it can be passed whole.
  - `skill/global-agents-md/references/rules.md`: thirteen rules worth offering, each with the mistake it prevents and how well it is supported.
- `tests/` holds seventeen behaviour scenarios (`tests/scenarios.md`) and a main fixture with 24 planted defects (`tests/fixture/AGENTS.md`). Five smaller fixtures cover a long file, a hostile line, an existing draft, a wrapper with lines of its own and a ban without a way out. The folder also holds a throwaway home script (`tests/make-home.sh`), which plants two more defects, and the results per skill version (`tests/results/`). Everything in the fixtures is made up: the person, the tools and the paths. Read `tests/scenarios.md` before changing the skill.
- `docs/research.md` is the evidence the skill is built from, with a support label per claim.

## Rules

- The skill text names no private path, personal tool or one person's rule. Examples use invented people.
- Facts about harnesses (paths, limits, import syntax) live only in `references/harnesses.md`, each with its source and the date it was checked.
- A claim about a study goes into `docs/research.md` only after it was compared with the paper's text.
- A change to the skill's behaviour comes with a test round: run the scenarios, record the result in `tests/results/<version>.md`.
- Writing: plain language, no em dashes, no hard wrapping in Markdown prose, dot decimals.
- Commits: Conventional Commits, no AI attribution trailers.
