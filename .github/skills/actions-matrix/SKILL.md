---
name: actions-matrix
description: Створення GitHub Actions CI-матриці для Ubuntu, Windows і macOS.
---

# GitHub Actions matrix

## Вхід

Файли `ci.sh` і `ci.cmd` вже створені та перевірені локально. Потрібна фіксована версія Python 3.12+; використовуй `3.12.10`.

## Дії

1. Створи `.github/workflows/ci.yml`.
2. Налаштуй події `push` і `pull_request` лише для гілок `develop` і `master`.
3. Створи рівно одну job з матрицею `os: [ubuntu-latest, windows-latest, macos-latest]`.
4. Використай кроки checkout, `actions/setup-python` з Python `3.12.10`, виклик `ci.sh` на Ubuntu/macOS або `ci.cmd` на Windows і завантаження `build/hello.pyz` через `actions/upload-artifact@v4`.
5. Назва артефакту має містити `${{ matrix.os }}`.
6. Не дублюй команди складання у YAML — workflow тільки викликає скрипт платформи. Не додавай інші job або елементи матриці.

## Очікувані файли

`.github/workflows/ci.yml` з двома тригерами, однією job, трьома платформами, фіксованим Python та завантаженням zipapp з назвою, що включає ОС.

## Приклад входу та результат

**Вхід:** перевірені `ci.sh`, `ci.cmd`, Python `3.12.10`.  
**Очікуваний результат:** одна CI job запускає відповідний скрипт на Ubuntu, Windows і macOS, після чого завантажує для кожної ОС `build/hello.pyz`.

## Перевірки

Переглянь `.github/workflows/ci.yml` і підтвердь:

- `push` та `pull_request` обмежені гілками `develop` і `master`;
- `matrix.os` містить рівно `ubuntu-latest`, `windows-latest`, `macos-latest`;
- checkout, setup-python, платформний скрипт і upload-artifact присутні;
- у YAML немає команд складання, що дублюють скрипти.

## Типова помилка

**Помилка:** Windows запускає `ci.sh` або інша ОС відсутня в матриці.  
**Виправлення:** додай умови `runner.os` для `ci.cmd` на Windows і `ci.sh` на Ubuntu/macOS; перевір, що матриця містить кожну з трьох ОС рівно один раз.
