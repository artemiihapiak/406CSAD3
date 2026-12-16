# hello — JavaScript-проєкт

**Студент:** Гап'як Артемій Дмитрович  
**Група:** КІ-406  
**№ у списку:** 3  
**Варіант:** 3

Навчальний проєкт для JavaScript на Node.js 24 LTS із CommonJS, npm scripts і Jest. Після генерації командою агента `init` програма виводитиме `Hello World`; модуль `src/calc.js` міститиме функцію `add(a, b)`, а тест `BasicAddition` перевірятиме додавання.

## Build Engineer

Агент GitHub Copilot, його skills і команди описані в `.github/agents/`, `.github/skills/` та `.github/prompts/`. Він створює каркас, налаштовує npm/Jest, локальні CI-скрипти й матричний GitHub Actions workflow.

Запуск із кореня репозиторію:

```powershell
copilot --agent build-engineer
```

Після запуску попросіть агента прочитати й виконати `.github/prompts/init.prompt.md`. Детальні інструкції для Copilot CLI, PowerShell, Git Bash і локальної перевірки наведені у [`docs/usage.md`](docs/usage.md). Команда `init` створюватиме файли програми та залежностей; під час підготовки самого агента вони не створюються.
