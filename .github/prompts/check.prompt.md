---
description: Нічого не змінює; перевіряє структуру, тести, архів, матрицю та Git-статус.
---

# `check`

## Передумови

Усі попередні етапи завершилися успішно. Ця команда нічого не створює і не змінює.

## Дії та перевірки

1. Перевір існування цільових файлів: `src/hello_app/__init__.py`, `src/hello_app/__main__.py`, `src/hello_app/calc.py`, `tests/test_calc.py`, `docs/`, `pyproject.toml`, `requirements-dev.txt`, `README.md`, `.gitignore`, `.gitattributes`, `ci.sh`, `ci.cmd`, `.github/workflows/ci.yml`, `build/hello.pyz`.
2. Перевір `pyproject.toml`: `pythonpath = ['src']`, `testpaths = ['tests']`; тест `test_basic_addition` присутній. Запусти `python -m pytest -q` інтерпретатором `.venv`.
3. Запусти `.venv`-інтерпретатором `build/hello.pyz` та перевір stdout `Hello World`.
4. Перевір workflow: `matrix.os` містить рівно `ubuntu-latest`, `windows-latest`, `macos-latest`; `strategy.fail-fast` дорівнює `false`; `actions/setup-python` задає `python-version: "3.12"` лише у форматі major.minor, без patch-номера; Windows запускає `.\ci.cmd` або крок має `shell: cmd`. Голий `ci.cmd` не є коректним викликом у PowerShell.
5. Перевір `.gitignore` на `.venv/` і `build/`. Переконайся, що ці каталоги не відстежуються (`git ls-files -- .venv build` не має повертати файлів). Переконайся, що секрети не були додані до файлів репозиторію; не друкуй значення секретів. Якщо знайшов можливий секрет, повідом лише шлях файлу та зупинись — не показуй значення.
6. Виконай `git status --short --branch` і повідом результат.

Команди перевірки запускай окремо, без pipeline і циклів. Нічого не виправляй у межах цього read-only етапу.

## Очікувані файли

Жодних нових чи змінених файлів. Очікується наявність цільової структури, успішні тести й робочий zipapp.

## Повідомлення про помилку

Для будь-якої невдалої перевірки повідом: `Помилка етапу check: <назва перевірки> не пройдена; <коротка причина>.` Не заявляй про завершення.
