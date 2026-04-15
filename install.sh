#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
CODEX_DIR="${HOME}/.codex"
CONFIG_PATH="${CODEX_DIR}/config.toml"
AGENTS_LINK="${HOME}/AGENTS.md"
GITIGNORE_LINK="${HOME}/.gitignore_global"

DEFAULT_MODEL="${CODEX_DEFAULT_MODEL:-gpt-5.4-mini}"
DEFAULT_REASONING="${CODEX_DEFAULT_REASONING:-medium}"
PRIMARY_PROJECT="${CODEX_PRIMARY_PROJECT:-}"
TRUSTED_PATHS="${CODEX_TRUSTED_PATHS:-$HOME}"

backup_if_exists() {
  local target="$1"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    cp -p "$target" "${target}.bak"
  fi
}

link_file() {
  local source="$1"
  local target="$2"
  backup_if_exists "$target"
  rm -f "$target"
  ln -s "$source" "$target"
}

mkdir -p "$CODEX_DIR"

link_file "${REPO_DIR}/AGENTS.md" "$AGENTS_LINK"
link_file "${REPO_DIR}/gitignore_global" "$GITIGNORE_LINK"

python3 - "$CONFIG_PATH" "$DEFAULT_MODEL" "$DEFAULT_REASONING" "$PRIMARY_PROJECT" "$TRUSTED_PATHS" <<'PY'
from __future__ import annotations

import sys
from pathlib import Path

config_path = Path(sys.argv[1])
default_model = sys.argv[2]
default_reasoning = sys.argv[3]
primary_project = sys.argv[4]
trusted_paths_raw = sys.argv[5]

paths = []
for item in trusted_paths_raw.split(":"):
    item = item.strip()
    if not item:
        continue
    if item not in paths:
        paths.append(item)

if primary_project and primary_project not in paths:
    paths.insert(0, primary_project)

lines = [
    'personality = "pragmatic"',
    f'model = "{default_model}"',
    f'model_reasoning_effort = "{default_reasoning}"',
    f'experimental_instructions_file = "{Path.home() / "AGENTS.md"}"',
    "",
]

for path in paths:
    lines.extend(
        [
            f'[projects."{path}"]',
            'trust_level = "trusted"',
        ]
    )
    if primary_project and path == primary_project:
        lines.append(f'model_reasoning_effort = "{default_reasoning}"')
    lines.append("")

lines.extend(
    [
        "[notice.model_migrations]",
        '"gpt-5.3-codex" = "gpt-5.4"',
        "",
    ]
)

config_path.write_text("\n".join(lines))
PY

git config --global core.excludesfile "$GITIGNORE_LINK"

printf 'Installed Codex global setup from %s\n' "$REPO_DIR"
printf 'Generated %s\n' "$CONFIG_PATH"
printf 'Linked %s -> %s\n' "$AGENTS_LINK" "${REPO_DIR}/AGENTS.md"
printf 'Linked %s -> %s\n' "$GITIGNORE_LINK" "${REPO_DIR}/gitignore_global"
