---
description: Створює GitHub Actions workflow з єдиною кросплатформною матрицею.
---

# `create-actions`

## Передумови

`create-build` успішно перевірив `ci.sh`, `ci.cmd` та `build/hello.pyz`.

## Дії

1. Прочитай `.github/skills/actions-matrix/SKILL.md`.
2. Створи `.github/workflows/ci.yml`: `push` та `pull_request` для `develop` і `master`; одна job; матриця лише `ubuntu-latest`, `windows-latest`, `macos-latest`; `actions/checkout@v4`; `actions/setup-python@v5` з Python `3.12.10`; запуск `ci.cmd` на Windows і `ci.sh` на Ubuntu/macOS; `actions/upload-artifact@v4` для `build/hello.pyz` з назвою, що містить `${{ matrix.os }}`.
3. Не дублюй у YAML команди складання зі скриптів. Не додавай job або ОС.

## Очікувані файли

`.github/workflows/ci.yml`.

## Перевірки

Перевір структуру YAML і підтверди одну job, рівно три ОС у матриці, обидва тригери для двох гілок, потрібні кроки і відсутність дубльованих команд збірки.

## Повідомлення про помилку

Якщо workflow не відповідає контракту, повідом: `Помилка етапу create-actions: CI workflow не відповідає вимогам матриці або кроків; перевірте .github/workflows/ci.yml.` Зупинись.
