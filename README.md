# Codex Global Setup

Public-safe setup files for my preferred Codex CLI workflow.

This repo is meant to be cloned onto a machine and installed locally. The shareable files stay in the repo, while machine-specific config is generated from environment variables.

## What It Manages

- `~/AGENTS.md` as a symlink to this repo's `AGENTS.md`
- `~/.gitignore_global` as a symlink to this repo's `gitignore_global`
- `~/.codex/config.toml` generated from environment variables
- Git global `core.excludesfile` pointing at `~/.gitignore_global`

## Public Safety

This repo is designed to be safe to publish.

- Do not commit real `~/.codex/` contents.
- Do not commit machine-specific path exports or secrets.
- Put local values in your shell config or an untracked local file.

## Environment Variables

Set any machine-specific values in `~/.zshrc` or an untracked file that it sources.

Supported variables:

- `CODEX_DEFAULT_MODEL`
  Default: `gpt-5.4-mini`
- `CODEX_DEFAULT_REASONING`
  Default: `medium`
- `CODEX_PRIMARY_PROJECT`
  Optional path for a main trusted project
- `CODEX_TRUSTED_PATHS`
  Colon-separated list of trusted paths to add to `config.toml`

## Install

```sh
./install.sh
```

## Example Shell Setup

Start from [codex-env.example.zsh](./codex-env.example.zsh) and move the real values into your own shell config.
