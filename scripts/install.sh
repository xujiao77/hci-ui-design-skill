#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="hci-ui-design"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
SRC_DIR="${REPO_ROOT}/skills/${SKILL_NAME}"

TARGET="all"    # claude | codex | antigravity | all
SCOPE="global"  # global | project
PROJECT_DIR="$(pwd)"

usage() {
  cat <<EOF
Install ${SKILL_NAME} skill for Claude Code and/or OpenAI Codex.

Usage:
  ./scripts/install.sh [--target claude|codex|antigravity|all] [--scope global|project] [--project-dir PATH]

Options:
  --target       Target agent: claude, codex, antigravity, or all (default: all)
  --scope        Install globally (~/.claude, ~/.codex) or in a project (.claude, .agents) (default: global)
  --project-dir  Target project directory when --scope project is used (default: current directory)
  -h, --help     Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target) TARGET="$2"; shift 2 ;;
    --scope) SCOPE="$2"; shift 2 ;;
    --project-dir) PROJECT_DIR="$2"; shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

if [[ ! -f "${SRC_DIR}/SKILL.md" ]]; then
  echo "Error: Skill source not found at ${SRC_DIR}" >&2
  exit 1
fi

install_to() {
  local dest="$1"
  mkdir -p "$(dirname "${dest}")"
  rm -rf "${dest}"
  cp -R "${SRC_DIR}" "${dest}"
  echo "Installed ${SKILL_NAME} -> ${dest}"
}

if [[ "${TARGET}" == "claude" || "${TARGET}" == "all" ]]; then
  if [[ "${SCOPE}" == "global" ]]; then
    install_to "${HOME}/.claude/skills/${SKILL_NAME}"
  else
    install_to "${PROJECT_DIR}/.claude/skills/${SKILL_NAME}"
  fi
fi

if [[ "${TARGET}" == "codex" || "${TARGET}" == "all" ]]; then
  if [[ "${SCOPE}" == "global" ]]; then
    install_to "${HOME}/.codex/skills/${SKILL_NAME}"
  else
    install_to "${PROJECT_DIR}/.agents/skills/${SKILL_NAME}"
  fi
fi

if [[ "${TARGET}" == "antigravity" || "${TARGET}" == "all" ]]; then
  if [[ "${SCOPE}" == "global" ]]; then
    install_to "${HOME}/.gemini/config/skills/${SKILL_NAME}"
  else
    install_to "${PROJECT_DIR}/.agents/skills/${SKILL_NAME}"
  fi
fi

echo "Done! Restart or start a new session in Claude Code / Codex / Antigravity to use ${SKILL_NAME}."
