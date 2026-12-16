# hello — JavaScript-проєкт

**Студент:** Гап'як Артемій Дмитрович  
**Група:** КІ-406  
**№ у списку:** 3  
**Варіант:** 3

Навчальний проєкт для JavaScript на Node.js 24 LTS із CommonJS, npm scripts і Jest. Програма виводить `Hello World`; модуль `src/calc.js` експортує функцію `add(a, b)`, а тест `BasicAddition` перевіряє додавання.

## Запуск

```powershell
npm ci
npm start
```

Для складання й тестів виконайте `npm run build` і `npm test`.

## Build Engineer

Агент GitHub Copilot, його skills і команди описані в `.github/agents/`, `.github/skills/` та `.github/prompts/`. Він створює каркас, налаштовує npm/Jest, локальні CI-скрипти й матричний GitHub Actions workflow.

Запуск із кореня репозиторію:

```powershell
copilot --agent build-engineer
```

Попросіть агента прочитати й виконати `.github/prompts/init.prompt.md`. Детальні інструкції для Copilot CLI, PowerShell, Git Bash і локальної перевірки наведені у [`docs/usage.md`](docs/usage.md).
Команди Copilot CLI з обмеженнями дозволів описані в [розділі «Запуск через GitHub Copilot CLI»](docs/usage.md#запуск-через-github-copilot-cli).
