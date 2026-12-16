---
name: build-and-test
description: Налаштовує npm scripts, Jest, формування виконуваного build/hello.js і локальні CI-скрипти. Використовуй для складання та тестування JavaScript-проєкту.
---

# Складання й тестування

## Передумови та вхідні дані

Потрібні Node.js 24 LTS, npm і базові `src/index.js` та `src/calc.js`. Для цього проєкту точка входу в npm — `hello`; модулі використовують CommonJS. Не встановлюй системні програми без запиту.

## Дії

1. Перевір наявні файли та зміни; не перезаписуй сумісну конфігурацію й не дублюй поля чи скрипти.
2. Створи або доповни `package.json` з назвою `hello`, типом модулів `commonjs` і скриптами:
   - `build`: `node scripts/build.js`
   - `test`: `jest`
   - `start`: `node build/hello.js`
3. Додай Jest як `devDependency` із точною версією (без `^` і `~`) та створи `package-lock.json`. Для початкового створення lock-файла встанови зафіксовану версію через `npm install --save-dev --save-exact jest@<точна-версія>`. Після фіксації залежностей для встановлення використовуй `npm ci`.
4. Створи `scripts/build.js`, який створює `build/` і записує в `build/hello.js` виконуваний Node.js-файл із першим рядком `#!/usr/bin/env node`, що виводить `Hello World`. Забезпеч виконуваний біт на Unix-подібних системах, якщо це підтримується.
5. Створи `tests/calc.test.js` із тестом `BasicAddition`, що перевіряє `add(a, b)` з `src/calc.js`.
6. Створи `scripts/ci.sh` і `scripts/ci.bat`. Обидва скрипти послідовно виконують `npm ci`, `npm run build`, `npm test`, `node build/hello.js` і перевіряють, що вивід програми точно дорівнює `Hello World`. Будь-яка помилка або невідповідність виводу має повертати ненульовий код. `ci.sh` має зупинятися на першій помилці; `ci.bat` перевіряє код завершення кожної команди.
7. Переконайся, що `.gitignore` містить правило `build/`, і збережи інші наявні правила.

## Приклад входу

> Налаштуй проєкт hello на Jest із точною версією, створенням build/hello.js і перевірками для Linux/macOS та Windows.

## Очікуваний результат

Налаштовані `package.json`, `package-lock.json`, `scripts/build.js`, `tests/calc.test.js`, `scripts/ci.sh` і `scripts/ci.bat`. `npm run build` формує `build/hello.js`; тести Jest перевіряють `BasicAddition`.

## Перевірки

- Виконай `npm ci`, `npm run build` і `npm test`.
- Переконайся, що `node build/hello.js` виводить рівно `Hello World`.
- Переконайся, що `npm start` запускає побудовану програму.
- Переконайся, що `package.json` має назву `hello` і поле `"type": "commonjs"`.
- Перевір, що Jest у `package.json` має точну версію, а lock-файл присутній і узгоджений.
- Перевір оболонкові скрипти статично на відповідність послідовності команд і ненульовому коду помилки; запускай платформний скрипт у сумісному середовищі.

## Типова помилка

**Помилка:** `npm ci` повідомляє про невідповідність `package.json` і lock-файла.  
**Виправлення:** перевір точну версію Jest і синхронізуй lock-файл командою `npm install --package-lock-only`, після чого повтори `npm ci`. Не замінюй відтворюване встановлення на `npm install` у CI.
