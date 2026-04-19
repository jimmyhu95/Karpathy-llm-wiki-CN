#!/usr/bin/env bash
set -euo pipefail

REPO_URL="${1:-}"
if [[ -z "${REPO_URL}" ]]; then
  echo "Usage: bash scripts/publish_to_github.sh <your-github-repo-url>" >&2
  echo "Example: bash scripts/publish_to_github.sh git@github.com:yourname/llm-wiki-vault-cn.git" >&2
  exit 1
fi

if [[ ! -d .git ]]; then
  git init
fi

git add .
if ! git diff --cached --quiet; then
  git commit -m "feat: 工程化改造（中文目录 + Obsidian/插件安装脚本）"
fi

git branch -M main

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "${REPO_URL}"
else
  git remote add origin "${REPO_URL}"
fi

git push -u origin main

echo "Published to ${REPO_URL}"
