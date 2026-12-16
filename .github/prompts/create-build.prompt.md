---
name: create-build
description: Виконує skill build-and-test для npm, Jest і локальних CI-скриптів.
agent: build-engineer
---

# Передумови

Етап `create-project` завершився успішно. Файли `src/index.js` і `src/calc.js` присутні; Node.js 24 і npm доступні.

# Дії

Виконай skill `build-and-test`: налаштуй `package.json` зі скриптами `build`, `test`, `start`; зафіксуй точну версію Jest і lock-файл; створи `scripts/build.js`, тест `BasicAddition` у `tests/calc.test.js`, `scripts/ci.sh` та `scripts/ci.bat`. Обидва CI-скрипти мають виконувати `npm ci`, `npm run build`, `npm test`, запуск `node build/hello.js` і точне порівняння виводу з `Hello World`, повертаючи ненульовий код після помилки. Не перезаписуй несумісні наявні файли.

# Очікувані файли

- `package.json`, `package-lock.json`
- `scripts/build.js`, `scripts/ci.sh`, `scripts/ci.bat`
- `tests/calc.test.js`
- Під час перевірки: `build/hello.js` (ігнорується Git)

# Команди перевірки

- `npm ci`
- `npm run build`
- `npm test`
- `node build/hello.js`

# Повідомлення про помилку

У разі невдачі повідом: `Помилка етапу create-build: <команда та конкретна причина>. Перевірте Node.js/npm, узгодженість package.json із package-lock.json і вимоги skill build-and-test.` Не переходь до наступного етапу.
