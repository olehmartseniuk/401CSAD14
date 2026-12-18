---
description: Налаштовує venv, pytest, кросплатформні скрипти та архів hello.pyz.
---

# `create-build`

## Передумови

`create-project` успішно створив і перевірив пакет; доступний Python 3.12+.

## Дії

1. Прочитай `.github/skills/venv-pytest/SKILL.md`.
2. Створи `pyproject.toml` з метаданими та налаштуванням pytest `pythonpath = ['src']`, `testpaths = ['tests']`.
3. Створи `requirements-dev.txt` з pytest у точній версії та `tests/test_calc.py` з тестом `test_basic_addition`.
4. Створи `ci.sh` і `ci.cmd`. Кожен має створити `.venv`, встановити залежності через `python -m pip` свого середовища, запустити `python -m pytest -q`, створити `build/hello.pyz` через `python -m zipapp` з `src` і точкою входу `hello_app.__main__:main`, запустити архів, надрукувати його фактичний stdout у лог перед порівнянням і перевірити точний stdout `Hello World`. Будь-яка помилка мусить завершити скрипт ненульовим кодом.
5. Виконай відповідний скрипт для поточної ОС. У PowerShell запускай Windows-скрипт без оператора `&` через `cmd.exe /d /c '.\ci.cmd'`. Не встановлюй пакети поза `.venv`.

## Очікувані файли

`pyproject.toml`, `requirements-dev.txt`, `tests/test_calc.py`, `ci.sh`, `ci.cmd`; локальні артефакти `.venv/` і `build/hello.pyz`.

## Перевірки

Виконай платформний скрипт, а також окремо переконайся, що тест проходить і `python build/hello.pyz` виводить рівно `Hello World`. У PowerShell запускай `.venv`-інтерпретатор, наприклад, як `cmd.exe /d /c '.\.venv\Scripts\python.exe -m pytest -q'` та `cmd.exe /d /c '.\.venv\Scripts\python.exe build\hello.pyz'`; не використовуй `&`. Після невдалого кроку зупинись.

## Повідомлення про помилку

Якщо інсталяція або перевірка не вдалася, повідом: `Помилка етапу create-build: <команда> завершилася з помилкою; <коротка причина>.` Не встановлюй pytest глобально і не переходь до CI.
