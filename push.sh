#!/usr/bin/env bash
# كيرفع مشروع الاختبار لـ GitHub (مستودع منفصل whisper-android-test) وكيبدا البناء
set -e
cd "$(dirname "$0")"
pkg install -y git gh >/dev/null 2>&1 || true
gh auth status >/dev/null 2>&1 || gh auth login --hostname github.com --git-protocol https --web
gh auth setup-git
git config --global user.name  >/dev/null 2>&1 || git config --global user.name  "SEHMotion"
git config --global user.email >/dev/null 2>&1 || git config --global user.email "reels@users.noreply.github.com"
[ -d .git ] || git init -b main
git add -A; git commit -m "whisper android build test" >/dev/null 2>&1 || true
U=$(gh api user -q .login)
if gh repo view "$U/whisper-android-test" >/dev/null 2>&1; then
  git remote remove origin >/dev/null 2>&1 || true
  git remote add origin "https://github.com/$U/whisper-android-test.git"
  git push -u origin main --force
else
  gh repo create whisper-android-test --public --source=. --remote=origin --push
fi
echo "تابع البناء:  gh run watch"
