# Execution Rules

## Scripts (mandatory)
- Use ./scripts/setup.sh for dependency management
- Use ./scripts/test.sh for running tests
- Use ./scripts/run.sh for running the application
- Use ./scripts/reset.sh before debugging or when state may be inconsistent

Do NOT run raw commands like:
- pytest
- python
- uv

## Shell usage
- Allowed: ls, cat, grep, git status
- Avoid destructive commands (rm, mv, chmod, git reset) unless explicitly instructed

## State management
- Prefer clean runs using reset.sh when debugging issues

## General
- Follow project scripts over ad-hoc commands
