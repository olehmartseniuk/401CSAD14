---
name: actions-matrix
description: Створення GitHub Actions CI-матриці для Ubuntu, Windows і macOS.
---

# GitHub Actions matrix

## Вхід

Файли `ci.sh` і `ci.cmd` вже створені та перевірені локально. Для CI використовуй Python `3.12` у форматі major.minor без номера patch: `actions/setup-python` сам вибере доступний patch-реліз для кожної ОС.

## Перевірені версії actions

| Action | Зафіксована версія | `runs.using` | Дата перевірки |
| --- | --- | --- | --- |
| `actions/checkout` | `v5` | `node24` | 2026-12-18 |
| `actions/setup-python` | `v6` | `node24` | 2026-12-18 |
| `actions/upload-artifact` | `v6` | `node24` | 2026-12-18 |

Використовуй ці версії без обов'язкової мережевої перевірки. За наявності доступу до GitHub можна звірити `action.yml` на відповідному тегу; якщо мережа недоступна або запит заблокований, зафіксуй попередження і продовжуй за цією таблицею, не зупиняючи `create-actions` чи `check`.

## Дії

1. Створи `.github/workflows/ci.yml`.
2. Налаштуй події `push` і `pull_request` лише для гілок `develop` і `master`.
3. Створи рівно одну job з матрицею `os: [ubuntu-latest, windows-latest, macos-latest]` і `strategy.fail-fast: false`.
4. Використай зафіксовані вище версії `actions/checkout`, `actions/setup-python` і `actions/upload-artifact`; setup-python має Python `3.12` (лише major.minor, без patch). Запускай `ci.sh` на Ubuntu/macOS або `.\ci.cmd` на Windows. Якщо вирішиш виконати онлайн-перевірку, звір `runs.using` у `action.yml` з таблицею; недоступність мережі — лише попередження, а не причина зупиняти роботу.
5. Назва артефакту має містити `${{ matrix.os }}`.
6. Не дублюй команди складання у YAML — workflow тільки викликає скрипт платформи. Не додавай інші job або елементи матриці.

## Очікувані файли

`.github/workflows/ci.yml` з двома тригерами, однією job, трьома платформами, Python `3.12` без patch-фіксації та завантаженням zipapp з назвою, що включає ОС.

## Приклад входу та результат

**Вхід:** перевірені `ci.sh`, `ci.cmd`, Python `3.12`.
**Очікуваний результат:** одна CI job запускає відповідний скрипт на Ubuntu, Windows і macOS, після чого завантажує для кожної ОС `build/hello.pyz`.

## Перевірки

Переглянь `.github/workflows/ci.yml` і підтвердь:

- `push` та `pull_request` обмежені гілками `develop` і `master`;
- `matrix.os` містить рівно `ubuntu-latest`, `windows-latest`, `macos-latest`;
- checkout, setup-python, платформний скрипт і upload-artifact присутні;
- `strategy.fail-fast` дорівнює `false`;
- `python-version` дорівнює `3.12` і містить лише major.minor, щоб `setup-python` міг вибрати доступний patch-реліз на кожному runner;
- крок Windows запускає `.\ci.cmd` (або має `shell: cmd`), щоб команда працювала в PowerShell;
- у YAML немає команд складання, що дублюють скрипти;
- версії actions відповідають таблиці вище. Онлайн-перевірка не є обов'язковою; не вважай відсутність мережі помилкою.

## Типова помилка

**Помилка:** Windows запускає `ci.sh`, викликає `ci.cmd` без `.\` у PowerShell або інша ОС відсутня в матриці.
**Виправлення:** додай умови `runner.os` для `.\ci.cmd` на Windows і `ci.sh` на Ubuntu/macOS; перевір, що матриця містить кожну з трьох ОС рівно один раз.

**Помилка:** workflow фіксує patch-реліз Python, якого немає в cache одного з runner-ів.
**Виправлення:** вкажи Python `3.12` без patch-номера, щоб `actions/setup-python` визначав сумісний доступний patch-реліз для поточної ОС.
