#!/bin/zsh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

GITHUB_USER="${1:-zjloveit}"
REPO_NAME="${2:-zhenxun-privacy-cn}"
REMOTE="git@github.com:${GITHUB_USER}/${REPO_NAME}.git"
PAGES_URL="https://${GITHUB_USER}.github.io/${REPO_NAME}/"

if ! git rev-parse --git-dir >/dev/null 2>&1; then
  git init
  git branch -M main
fi

git add docs/ scripts/publish-github-pages.sh README.md .gitignore 2>/dev/null || true
git add docs/

if git diff --cached --quiet; then
  echo "没有需要提交的 docs 变更。"
else
  git commit -m "Publish privacy policy for 震讯 (CN GitHub Pages)"
fi

if git remote get-url origin >/dev/null 2>&1; then
  git remote set-url origin "$REMOTE"
else
  git remote add origin "$REMOTE"
fi

echo "推送到: $REMOTE"
git push -u origin main

echo ""
echo "=========================================="
echo "请在 GitHub 开启 Pages："
echo "  https://github.com/${GITHUB_USER}/${REPO_NAME}/settings/pages"
echo "  Source: Deploy from branch → main → /docs"
echo ""
echo "App Store Connect URL："
echo "  隐私政策: ${PAGES_URL}"
echo "  技术支持: ${PAGES_URL}support.html"
echo "  营销网址: ${PAGES_URL}"
echo "=========================================="
