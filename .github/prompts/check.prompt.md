---
name: check
description: Перевіряє структуру, npm, складання, тести, workflow та Git без редагування вихідних файлів.
agent: build-engineer
---

# Передумови

Усі попередні етапи завершились успішно. Потрібні Node.js 24 і npm. Виконуй команди з кореня репозиторію, використовуючи відносні шляхи. Git-перевірки запускай лише окремими простими командами: `git status --short --branch`, `git check-ignore build/ node_modules/`, `git ls-files build node_modules` і `git ls-files --eol scripts/ci.sh scripts/ci.bat`. Не використовуй `git -C` або абсолютні шляхи. Перевірки не мають редагувати файли джерел, конфігурації чи документації та не мають видаляти файли. Команда складання може створити або оновити ігнорований `build/hello.js`; не трактуй це як зміну вихідного коду.

# Дії

1. Переконайся, що наявні `src/`, `tests/`, `scripts/`, `docs/`, `src/index.js`, `src/calc.js`, `scripts/build.js`, `tests/calc.test.js`, `package.json`, `package-lock.json`, `README.md` і `.gitignore`.
2. Перевір, що `package.json` має назву `hello`, `"type": "commonjs"`, скрипти `build`, `test`, `start`, Jest як точну версію у `devDependencies`, і що lock-файл присутній.
3. Виконай послідовно `npm ci`, `npm run build`, `npm test` і `node build/hello.js`; перевір точний вивід `Hello World`. Node.js дозволено запускати лише як `node build/hello.js` або через визначені npm-скрипти. Не використовуй `node -e` чи інші скриптові обгортки. Після першої помилки зупинись.
4. Перевір `.github/workflows/ci.yml`: `push` і `pull_request` на `develop` та `master`, одна job і матриця `os` рівно з `ubuntu-latest`, `windows-latest`, `macos-latest`.
5. Перевір, що кореневий `.gitattributes` наявний і містить `* text=auto eol=lf` та `*.bat text eol=crlf` (а також `*.cmd text eol=crlf`).
6. Виконай окремо `git ls-files --eol scripts/ci.sh scripts/ci.bat`. Перевір саме індексну колонку `i/`: для `scripts/ci.sh` має бути `i/lf`, а для `scripts/ci.bat` — атрибут `eol=crlf`. Кінці рядків робочої копії (`w/`) на Windows не є помилкою. Потім виконай окремо `git check-ignore build/ node_modules/` і переконайся, що обидва каталоги ігноруються; виконай `git ls-files build node_modules` і переконайся, що немає відстежуваних файлів. Перевір список відстежуваних файлів і зміни на наявність секретів виключно вбудованим інструментом пошуку по файлах агента (`search`). Не запускай пошук секретів через shell: заборонено використовувати `rg`, `grep` чи `Select-String` у shell. Виключи каталоги `.git`, `node_modules` і `build` із пошуку. Не виводь знайдені рядки, збіги чи значення секретів; якщо можливий секрет знайдено, повідом лише шлях до файлу й категорію секрету.
7. Виконай `git status --short --branch` і повідом результат. Не виправляй помилки автоматично: перевірка нічого не редагує.

# Очікувані файли

Перевіряються файли етапів `create-project`, `create-build` і `create-actions`. Перевірка не створює файлів проєкту вручну; `npm run build` може оновити лише ігнорований артефакт `build/hello.js`.

# Команди перевірки

- `npm ci`
- `npm run build`
- `npm test`
- `node build/hello.js`
- `git check-ignore build/ node_modules/`
- `git ls-files build node_modules`
- `git ls-files --eol scripts/ci.sh scripts/ci.bat`
- `git status --short --branch`

# Повідомлення про помилку

Для першої невдалої перевірки повідом: `Помилка етапу check: <назва перевірки та конкретна причина>. Перевірка зупинена; файли проєкту не редагувалися.` Якщо знайдено відстежуваний build/node_modules або можливий секрет, вкажи безпечний шлях і потрібну ручну дію, не розкриваючи значення секрету.
