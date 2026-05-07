#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  install-paperclaw-codex.sh <target-paper-repo>

Installs the PaperClaw Codex toolkit into a target paper-writing repo:
  - config.toml -> <target>/.codex/config.toml
  - agents/ -> <target>/.codex/agents/
  - skills/openclaw-paper-writing/ -> <target>/.agents/skills/openclaw-paper-writing/

If target files already exist, they are moved to:
  <target>/.paperclaw-codex-backups/<timestamp>/

This script only writes inside the target repo. It does not modify user-global Codex config.
EOF
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

if [[ $# -ne 1 ]]; then
  usage >&2
  exit 2
fi

TARGET_REPO=$1

if [[ ! -d "$TARGET_REPO" ]]; then
  echo "Error: target path is not an existing directory: $TARGET_REPO" >&2
  exit 1
fi

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

SOURCE_CONFIG="$SCRIPT_DIR/config.toml"
SOURCE_AGENTS="$SCRIPT_DIR/agents"
SOURCE_SKILL="$SCRIPT_DIR/skills/openclaw-paper-writing"

for path in "$SOURCE_CONFIG" "$SOURCE_AGENTS" "$SOURCE_SKILL"; do
  if [[ ! -e "$path" ]]; then
    echo "Error: toolkit source is incomplete; missing: $path" >&2
    exit 1
  fi
done

TARGET_REPO=$(cd "$TARGET_REPO" && pwd)
TARGET_CODEX="$TARGET_REPO/.codex"
TARGET_CODEX_AGENTS="$TARGET_CODEX/agents"
TARGET_AGENTS="$TARGET_REPO/.agents"
TARGET_SKILLS="$TARGET_AGENTS/skills"
TARGET_SKILL="$TARGET_SKILLS/openclaw-paper-writing"
TARGET_CONFIG="$TARGET_CODEX/config.toml"

BACKUP_ROOT="$TARGET_REPO/.paperclaw-codex-backups"
TIMESTAMP=$(date +"%Y%m%d-%H%M%S")
BACKUP_DIR="$BACKUP_ROOT/$TIMESTAMP"

backup_path() {
  local existing=$1
  local relative=${existing#"$TARGET_REPO"/}

  if [[ -e "$existing" ]]; then
    mkdir -p "$BACKUP_DIR/$(dirname "$relative")"
    mv "$existing" "$BACKUP_DIR/$relative"
    echo "Backed up $relative -> .paperclaw-codex-backups/$TIMESTAMP/$relative"
  fi
}

mkdir -p "$TARGET_CODEX" "$TARGET_SKILLS"

backup_path "$TARGET_CONFIG"
backup_path "$TARGET_CODEX_AGENTS"
backup_path "$TARGET_SKILL"

cp -a "$SOURCE_CONFIG" "$TARGET_CONFIG"
cp -a "$SOURCE_AGENTS" "$TARGET_CODEX_AGENTS"
cp -a "$SOURCE_SKILL" "$TARGET_SKILL"

echo "Installed PaperClaw Codex toolkit into: $TARGET_REPO"
echo "  config: .codex/config.toml"
echo "  agents: .codex/agents/"
echo "  skill:  .agents/skills/openclaw-paper-writing/"
echo
echo "Restart or refresh Codex in the target repo before using the paperclaw_* custom agents."
