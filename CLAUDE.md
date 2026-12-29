# template-nix-flake

<!--
  Starter file from template-agents (generate_claude_md). Copier never
  overwrites it on update, so fill it in and keep it current.
-->

The agent workflow (tickets, agents, git rules) is in `.claude/rules/agent-workflow.md`, which Claude Code loads automatically. This file describes the project itself. The agents rely on it for the layout, the commands, and the code conventions.

## Layout

- `copier.yml`: the questions, and the migrations and the task that locks the flake.
- `template/`: the files of a generated project. Only `*.jinja` files are rendered; file names always are.
- `test/<case>/run_test.sh`: checks one generated project. `create-test-projects` in the `Justfile` generates it in `test/<case>/files/` (ignored by Git), with the answers of that case.
- `run-copier.sh`, `flake.nix`: the `nix run` wrapper, and the dev shell.

## Commands

- `just check` generates every test project and runs its checks. Run it before you consider work done.
- `just create-test-projects` only generates the test projects, to inspect them.
- Both need Nix and direnv, so run them outside the Claude Code sandbox.

## Conventions

- Commit messages: Conventional Commits, with `!` for changes that existing projects have to act on.
- A renamed question needs an entry in `_migrations`, so that updates keep the recorded answer.
- `nixpkgs_version` is hidden and not recorded, so that updates bring version bumps to projects.
- A new question or option needs a test case that covers it.
