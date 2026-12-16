---
name: create-actions
description: Виконує skill github-actions для матричного GitHub Actions workflow.
agent: build-engineer
---

# Передумови

Етап `create-build` завершився успішно. Існують `scripts/ci.sh` і `scripts/ci.bat`, а `.gitignore` ігнорує `build/`.

# Дії

Виконай skill `github-actions`. Створи або ідемпотентно доповни `.github/workflows/ci.yml`: тригери `push` і `pull_request` для `develop` і `master`, одна job, матриця рівно з Ubuntu, Windows і macOS, кроки checkout, Node.js setup, виклик відповідного CI-скрипту й завантаження `build/`. Не дублюй команди складання в YAML.

# Очікувані файли

- `.github/workflows/ci.yml`

# Команди перевірки

- Перевір YAML-синтаксис доступним наявним інструментом; не встановлюй нові програми без запиту.
- Перевір три значення `matrix.os`, тригери й виклики скриптів.
- `git status --short`

# Повідомлення про помилку

У разі невдачі повідом: `Помилка етапу create-actions: <конкретна причина>. Перевірте структуру workflow та передумови skill github-actions.` Не переходь до наступного етапу.
