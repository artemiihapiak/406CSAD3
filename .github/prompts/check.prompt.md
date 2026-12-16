---
name: check
description: Перевіряє структуру, npm, складання, тести, workflow та Git без редагування вихідних файлів.
agent: build-engineer
---

# Передумови

Усі попередні етапи завершились успішно. Потрібні Node.js 24 і npm. Перевірки не мають редагувати файли джерел, конфігурації чи документації та не мають видаляти файли. Команда складання може створити або оновити ігнорований `build/hello.js`; не трактуй це як зміну вихідного коду.

# Дії

1. Переконайся, що наявні `src/`, `tests/`, `scripts/`, `docs/`, `src/index.js`, `src/calc.js`, `scripts/build.js`, `tests/calc.test.js`, `package.json`, `package-lock.json`, `README.md` і `.gitignore`.
2. Перевір, що `package.json` має назву `hello`, `"type": "commonjs"`, скрипти `build`, `test`, `start`, Jest як точну версію у `devDependencies`, і що lock-файл присутній.
3. Виконай `npm ci`, `npm run build`, `npm test` і `node build/hello.js`; перевір точний вивід `Hello World`. Після першої помилки зупинись.
4. Перевір `.github/workflows/ci.yml`: `push` і `pull_request` на `develop` та `master`, одна job і матриця `os` рівно з `ubuntu-latest`, `windows-latest`, `macos-latest`.
5. Перевір через Git, що `build/` і `node_modules/` не відстежуються. Перевір список відстежуваних файлів і зміни на наявність секретів, не друкуючи значення секретів. Якщо знайдено можливий секрет, повідом лише шлях і категорію, не виводь його вміст.
6. Виконай `git status --short --branch` і повідом результат. Не виправляй помилки автоматично: перевірка нічого не редагує.

# Очікувані файли

Перевіряються файли етапів `create-project`, `create-build` і `create-actions`. Перевірка не створює файлів проєкту вручну; `npm run build` може оновити лише ігнорований артефакт `build/hello.js`.

# Команди перевірки

- `npm ci`
- `npm run build`
- `npm test`
- `node build/hello.js`
- `git ls-files build node_modules`
- `git status --short --branch`

# Повідомлення про помилку

Для першої невдалої перевірки повідом: `Помилка етапу check: <назва перевірки та конкретна причина>. Перевірка зупинена; файли проєкту не редагувалися.` Якщо знайдено відстежуваний build/node_modules або можливий секрет, вкажи безпечний шлях і потрібну ручну дію, не розкриваючи значення секрету.
