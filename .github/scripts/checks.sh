#!/usr/bin/env bash
# Две проверки базы знаний: шапки файлов (правило 5) и секрет-скан (правило 3).
# Запускается GitHub Action на каждый pull request. Можно гонять и локально: bash .github/scripts/checks.sh
set -uo pipefail

fail=0

echo "== Проверка шапок (frontmatter) =="
# Файлы-входы и служебное шапку не несут — исключаем.
while IFS= read -r f; do
  case "$f" in
    README.md|README.en.md|CLAUDE.md|AGENTS.md|GEMINI.md|SETUP.md|CONTRIBUTING.md) continue ;;
    .github/*) continue ;;
  esac
  if [ "$(head -n1 "$f")" != "---" ]; then
    echo "  ❌ нет шапки: $f"; fail=1; continue
  fi
  block=$(awk 'NR==1{next} /^---/{exit} {print}' "$f")
  for key in owner stability last_reviewed; do
    printf '%s\n' "$block" | grep -qE "^${key}:" || { echo "  ❌ в шапке нет '${key}': $f"; fail=1; }
  done
done < <(git ls-files '*.md')
[ "$fail" -eq 0 ] && echo "  ✅ шапки на месте"

echo
echo "== Секрет-скан =="
# Сильные паттерны настоящих секретов. Слова «пароль/token» в тексте правил НЕ ловим —
# только формы реальных ключей и токенов.
patterns='ghp_[0-9A-Za-z]{36}|github_pat_[0-9A-Za-z_]{20,}|gh[ousr]_[0-9A-Za-z]{20,}|sk-(ant-)?[0-9A-Za-z_-]{20,}|AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z_-]{35}|xox[baprs]-[0-9A-Za-z-]{10,}|-----BEGIN [A-Z ]*PRIVATE KEY-----'
# .github/ исключаем: в этом скрипте сами паттерны, иначе он поймал бы себя.
hits=$(git ls-files | grep -v '^\.github/' | xargs grep -EnI "$patterns" 2>/dev/null)
if [ -n "$hits" ]; then
  echo "  ❌ похоже на секрет — проверь и убери (правило 3):"
  printf '%s\n' "$hits" | sed 's/^/    /'
  fail=1
else
  echo "  ✅ секретов не найдено"
fi

echo
if [ "$fail" -ne 0 ]; then
  echo "Проверки не пройдены. Поправь отмеченное и обнови PR."
  exit 1
fi
echo "Все проверки пройдены."
