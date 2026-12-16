---
name: create-project
description: Виконує skill project-scaffold для базового JavaScript-каркаса.
agent: build-engineer
---

# Передумови

Етап `git-init` завершився успішно. Мова й назва проєкту визначені; використовуй JavaScript (Node.js 24 LTS, CommonJS), назву `hello`.

# Дії

Виконай skill `project-scaffold`. Збережи наявні файли, створи каталоги `src/`, `tests/`, `scripts/`, `docs/`, файли `src/index.js`, `src/calc.js`, README й правила `.gitignore`, потрібні цьому skill. Не створюй `package.json`, тести чи код складання на цьому етапі — це робота етапу `create-build`.

# Очікувані файли

- `src/index.js`
- `src/calc.js`
- `README.md`
- `.gitignore`
- Каталоги `src/`, `tests/`, `scripts/`, `docs/`

# Команди перевірки

- `node src/index.js`
- `git check-ignore build/ node_modules/`
- `git status --short`

# Повідомлення про помилку

У разі невдачі повідом: `Помилка етапу create-project: <конкретна причина>. Перевірте наявні файли та передумови skill project-scaffold.` Не переходь до наступного етапу.
