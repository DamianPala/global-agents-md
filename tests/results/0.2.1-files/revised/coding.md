# Coding, commits and reviews

## Code

- **Defaults**: Follow the project's runtime, tooling and style conventions. Where none apply, use the defaults below for new code.
- **New projects**: For Python, use Python 3.12 via `pyenv`, type hints and Ruff. For Node, use Node 22 via `nvm`.
- **SQL**: Use uppercase keywords and one clause per line.
- **Functions**: Use at most 40 lines, four parameters and three levels of nesting.
- **Names**: Use English names without abbreviations, except `df` for DataFrames.
- **Comments**: Explain why. Leave no commented-out code.
- **Dependencies**: Justify each new dependency. Pin its version unless project policy says otherwise.
- **Dockerfiles**: Use slim images and never use `latest` tags.
- **Cleanup**: Tidy only what you touched.

## Checks

- **Tests**: Test new behaviour with the project's test suite. Use pytest only where the Python project already uses it.
- **Verification**: Run relevant checks. In projects using Ruff, run `ruff check` and `ruff format` on changed Python files.
- **Failures**: If a required check fails or cannot run, report the blocker and leave the task open.

## Commits

- **Format**: Use Conventional Commits with an imperative `type(scope): subject` of at most 72 characters.
- **Scope**: Keep one logical change per commit.
- **Tickets**: Reference the ticket number in the body when there is one.

## Reviews

- **Order**: Check correctness, data quality, readability, then performance.
- **Findings**: Cite `file:line` for each finding. In client-safe replies, name the affected behaviour instead of the path.
- **Options**: Lead with your recommendation and give the tradeoffs.
- **Second review**: If the change exceeds 10 files or 400 changed lines, ask a second agent to check correctness when one is available.
