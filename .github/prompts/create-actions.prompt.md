---
description: Створює GitHub Actions workflow з єдиною кросплатформною матрицею.
---

# `create-actions`

## Передумови

`create-build` успішно перевірив `ci.sh`, `ci.cmd` та `build/hello.pyz`.

## Дії

1. Прочитай `.github/skills/actions-matrix/SKILL.md`.
2. Створи `.github/workflows/ci.yml`: `push` та `pull_request` для `develop` і `master`; одна job; матриця лише `ubuntu-latest`, `windows-latest`, `macos-latest`; `strategy.fail-fast: false`; `actions/checkout@v5`; `actions/setup-python@v6` з Python `3.12` (major.minor без patch-номера, щоб обирати доступний patch-реліз на кожній ОС); запуск `.\ci.cmd` на Windows і `bash ci.sh` на Ubuntu/macOS; `actions/upload-artifact@v6` для `build/hello.pyz` з назвою, що містить `${{ matrix.os }}`. Перед твердженням про сумісність із Node.js 24 перевір `runs.using` у `action.yml` на відповідному тегу; для `upload-artifact@v6` має бути `node24` (у v5 — `node20`).
3. Не дублюй у YAML команди складання зі скриптів. Не додавай job або ОС.

## Очікувані файли

`.github/workflows/ci.yml`.

## Перевірки

Перевір структуру YAML і підтверди одну job, рівно три ОС у матриці, `fail-fast: false`, обидва тригери для двох гілок, потрібні кроки і відсутність дубльованих команд збірки. Переконайся, що `python-version` — саме `3.12` без patch-номера, а Windows запускає `.\ci.cmd` (або крок явно використовує `shell: cmd`), а не голе `ci.cmd`, яке PowerShell не знаходить.

## Повідомлення про помилку

Якщо workflow не відповідає контракту, повідом: `Помилка етапу create-actions: CI workflow не відповідає вимогам матриці або кроків; перевірте .github/workflows/ci.yml.` Зупинись.
