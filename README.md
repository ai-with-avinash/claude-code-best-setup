# claude-code-best-setup

Opinionated starter setup for working with Claude Code on Python projects. Bundles project rules, reusable prompt templates, and helper scripts to enforce a consistent dev workflow.

## What's inside

- **`.claude/rules/rules.md`** — execution rules Claude must follow (mandatory script usage, allowed shell commands, state management).
- **`.claude/prompts/`** — reusable prompt templates: `critique.txt`, `debug.txt`, `feature.txt`, `review.txt`, `senior_template.txt`.
- **`scripts/`** — required entry points for every workflow:
  - `setup.sh` — install/sync dependencies via `uv`
  - `run.sh` — run the application
  - `test.sh` — run the test suite
  - `reset.sh` — clean state before debugging
- **`pyproject.toml`** — Python ≥ 3.12, managed with `uv`.

## Setup

```bash
./scripts/setup.sh
```

Creates the venv, syncs dependencies from `pyproject.toml` + `uv.lock`.

## Run

```bash
./scripts/run.sh
```

## Test

```bash
./scripts/test.sh
```

## Reset

```bash
./scripts/reset.sh
```

Use before debugging or when local state may be inconsistent.

## Rules

Claude Code sessions in this repo follow `.claude/rules/rules.md`:
- Use the scripts above instead of raw `pytest` / `python` / `uv` commands.
- Shell usage limited to read-only commands (`ls`, `cat`, `grep`, `git status`).
- No destructive commands (`rm`, `mv`, `chmod`, `git reset`) unless explicitly instructed.

## Requirements

- Python ≥ 3.12
- [uv](https://github.com/astral-sh/uv) for dependency management
