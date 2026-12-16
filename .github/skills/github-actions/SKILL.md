---
name: github-actions
description: Створює GitHub Actions workflow для перевірки npm-проєкту на Ubuntu, Windows і macOS та завантаження build-артефакту.
---

# GitHub Actions

## Передумови

Потрібні `scripts/ci.sh`, `scripts/ci.bat` і кореневий `.gitignore` із `build/`. Перевір наявний workflow, перш ніж створювати або змінювати його.

## Дії

1. Створи або ідемпотентно доповни `.github/workflows/ci.yml`.
2. Запускай workflow на `push` і `pull_request` до гілок `develop` і `master`.
3. Додай одну job із матрицею `os: [ubuntu-latest, windows-latest, macos-latest]` і `strategy.fail-fast: false`, щоб помилка на одній ОС не скасовувала інші jobs.
4. Додай кроки checkout, встановлення Node.js 24, запуск локального CI-скрипту — `bash scripts/ci.sh` для Ubuntu/macOS і `scripts/ci.bat` для Windows — та завантаження каталогу `build/` як артефакту. Використовуй актуальні мажорні версії офіційних actions: `actions/checkout@v7`, `actions/setup-node@v7` і `actions/upload-artifact@v7`.
5. Використовуй умовні кроки для вибору CI-скрипту за ОС. Команди складання, встановлення та тестування в YAML не дублюй: workflow має викликати скрипти з `scripts/`.
6. Не додавай повторних job чи кроків під час повторного запуску. Не змінюй інші workflow без потреби.

## Приклад входу

> Додай CI для hello на develop і master у Linux, Windows та macOS; перевірки виконуй через локальні скрипти, а build/ завантажуй як артефакт.

## Очікуваний результат

`.github/workflows/ci.yml` містить тригери для `push` і `pull_request`, матрицю з рівно трьох ОС, кроки checkout/setup-node/CI-script/upload-artifact та завантаження `build/`.

## Перевірки

- Перевір YAML і умови виконання для трьох платформ.
- Переконайся, що матриця має рівно `ubuntu-latest`, `windows-latest` і `macos-latest`.
- Переконайся, що `strategy.fail-fast` дорівнює `false`, версії actions відповідають актуальним мажорним версіям, а анотації кожної job не містять попереджень.
- Переконайся, що YAML викликає `scripts/ci.sh` або `scripts/ci.bat`, а не дублює команди складання та тестування.
- Переконайся, що шлях артефакту — `build/`, а крок завантаження завершується помилкою, якщо файлів немає.

## Типова помилка

**Помилка:** workflow запускається, але не може знайти CI-скрипт або артефакт.  
**Виправлення:** звір шляхи з коренем репозиторію та перевір, що відповідний CI-скрипт створює `build/` до кроку завантаження.
