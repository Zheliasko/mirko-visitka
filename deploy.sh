#!/bin/bash
# Скрипт публикации визитки на GitHub Pages
# Использование: ./deploy.sh ВАШ_GITHUB_ЛОГИН

set -e
cd "$(dirname "$0")"
GITHUB_USER="${1:-}"

if [ -z "$GITHUB_USER" ]; then
  echo "Укажите логин GitHub: ./deploy.sh ваш_логин"
  exit 1
fi

REPO="mirko-visitka"
REMOTE="https://github.com/${GITHUB_USER}/${REPO}.git"

echo "=== Добавляю remote..."
git remote remove origin 2>/dev/null || true
git remote add origin "$REMOTE"

echo "=== Отправляю на GitHub..."
git push -u origin main

echo ""
echo "=== Готово! Включи GitHub Pages:"
echo "Открой: https://github.com/${GITHUB_USER}/${REPO}/settings/pages"
echo "Source: Deploy from a branch | Branch: main / (root) | Save"
echo ""
echo "Сайт: https://${GITHUB_USER}.github.io/${REPO}/"
