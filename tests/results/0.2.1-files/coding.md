# Coding, commits and reviews

## Code

- **Python**: Use Python 3.12 through `pyenv`, with type hints everywhere; run `ruff check` and `ruff format` before you hand back code.
- **Node**: Use Node 22 through `nvm`.
- **SQL**: Write keywords in uppercase, one clause per line.
- **Functions**: At most 40 lines and at most 4 parameters.
- **Nesting**: No deeper than three levels.
- **Names**: Use English, with no abbreviations except `df` for DataFrames.
- **Comments**: Explain why, not what; leave no commented-out code.
- **Cleanup**: Tidy what you touched, nothing more.
- **Dependencies**: Justify each new dependency and pin its version.
- **Dockerfiles**: Use slim base images and no `latest` tags.

## Tests

- **Coverage**: Every new function gets a pytest test.
- **Passing**: Tests must pass before you say a task is done.
- **Edge cases**: Test empty input, nulls, duplicate keys and time zones.
- **Mocks**: Mock only the network and the warehouse, never your own logic.
- **Fixtures**: Pipeline tests use the small fixtures in `tests/data/`, never production extracts.

## Commits

- **Format**: Use Conventional Commits, `type(scope): subject`, imperative, at most 72 characters.
- **Scope**: Keep one logical change per commit.
- **Tickets**: Reference the ticket number in the body when there is one.

## Reviews

- **Order**: Review correctness, data quality, readability, then performance.
- **Findings**: Point at `file:line` for every finding.
- **Options**: Give options with their tradeoffs, opening with the one you recommend.
- **Second reviewer**: For bigger reviews, start a second reviewer agent.
