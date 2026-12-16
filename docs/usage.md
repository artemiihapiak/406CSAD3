# Використання агента й локальна перевірка

## Потрібне середовище

- Git-репозиторій, відкритий у його кореневому каталозі.
- GitHub Copilot CLI для запуску custom agent.
- Node.js 24 LTS і npm для складання та тестів.
- PowerShell або Git Bash у Windows.

Агент не встановлює Node.js, Git або інші системні програми. Якщо потрібної програми немає, встановіть її окремо за правилами вашого середовища.

## Запуск у Copilot CLI

У PowerShell або Git Bash із кореня репозиторію запустіть інтерактивного агента:

```powershell
copilot --agent build-engineer
```

У сесії попросіть його прочитати й виконати `.github/prompts/init.prompt.md`. Для одноразового запуску використовуйте параметр prompt:

```powershell
copilot --agent build-engineer -p "Read and execute .github/prompts/init.prompt.md from the repository root."
```

Переконайтеся, що CLI розпізнає skills командою `/skills`; назви skills — `project-scaffold`, `build-and-test` і `github-actions`. У цій збірці Copilot CLI файли VS Code prompt `.github/prompts/*.prompt.md` не завантажуються як slash-команди. Тому `/init` не слід вважати доступною CLI-командою: передайте агенту шлях до файлу `init.prompt.md` звичайним запитом.

## Запуск через GitHub Copilot CLI

У PowerShell із кореня репозиторію запустіть оркестратор:

```powershell
copilot --agent build-engineer -p 'Виконай init з .github/prompts/init.prompt.md для проєкту hello' --allow-tool write --allow-tool 'shell(npm:*)' --allow-tool 'shell(node:*)' --allow-tool 'shell(git status)' --allow-tool 'shell(git ls-files)' --allow-tool 'shell(git check-ignore)' --allow-tool 'shell(bash:*)' --allow-tool 'shell(cmd.exe:*)' --deny-tool 'shell(git push)' --deny-tool 'shell(git commit)' --deny-tool 'shell(rm)' --deny-tool 'shell(Remove-Item)'
```

Для окремої перевірки використайте ті самі дозволи й заборони з prompt для `check`:

```powershell
copilot --agent build-engineer -p 'Виконай check з .github/prompts/check.prompt.md' --allow-tool write --allow-tool 'shell(npm:*)' --allow-tool 'shell(node:*)' --allow-tool 'shell(git status)' --allow-tool 'shell(git ls-files)' --allow-tool 'shell(git check-ignore)' --allow-tool 'shell(bash:*)' --allow-tool 'shell(cmd.exe:*)' --deny-tool 'shell(git push)' --deny-tool 'shell(git commit)' --deny-tool 'shell(rm)' --deny-tool 'shell(Remove-Item)'
```

`--allow-tool` задає команди й інструменти, потрібні для роботи; `--deny-tool` явно забороняє небезпечні дії. Агент сам не виконує push, commit або видалення файлів, а заборона має пріоритет над дозволом. Правила shell не обмежують аргументи `node`, тому заборону обходити обмеження через `node -e` зафіксовано в маніфесті агента `.github/agents/build-engineer.agent.md`.

## Локальна перевірка в PowerShell

З кореня репозиторію:

```powershell
node --version
npm --version
npm ci
npm run build
npm test
node build/hello.js
```

Очікуваний вивід останньої команди — рівно `Hello World`. Запуск об'єднаного CI-сценарію:

```powershell
scripts\ci.bat
```

Перевір Git-статус та ігнорування build-артефактів:

```powershell
git status --short --branch
git check-ignore build/ node_modules/
```

## Локальна перевірка в Git Bash

У Git Bash із кореня репозиторію:

```bash
node --version
npm --version
npm ci
npm run build
npm test
node build/hello.js
```

Очікуваний вивід останньої команди — рівно `Hello World`. Запуск об'єднаного сценарію:

```bash
bash scripts/ci.sh
```

Усі кроки сценаріїв мають завершитися успішно; перша помилка повинна повертати ненульовий код завершення.
