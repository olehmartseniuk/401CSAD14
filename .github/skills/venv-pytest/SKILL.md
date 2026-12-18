---
name: venv-pytest
description: Налаштування venv, pytest, кросплатформних скриптів перевірки та виконуваного zipapp.
---

# Віртуальне середовище, pytest і zipapp

## Вхід

Готовий пакет `src/hello_app/` з `main()` та `add`, назва проєкту `hello`, Python 3.12+.

## Дії

1. Створи `pyproject.toml` з метаданими проєкту та конфігурацією pytest:

   ```toml
   [tool.pytest.ini_options]
   pythonpath = ['src']
   testpaths = ['tests']
   ```

   Не додавай непотрібних build-backend-ів чи runtime-залежностей.
2. Створи `requirements-dev.txt` з pytest, зафіксованим точною версією.
3. Створи `tests/test_calc.py` із тестом `test_basic_addition`, що перевіряє суму двох цілих чисел.
4. Створи `ci.sh` та `ci.cmd`. Кожен скрипт має послідовно:
   - створити `.venv` командою `python -m venv .venv`;
   - встановити залежності через інтерпретатор середовища (`.venv/bin/python -m pip install -r requirements-dev.txt` у `ci.sh`; `.venv\Scripts\python.exe -m pip install -r requirements-dev.txt` у `ci.cmd`);
   - запустити `.venv`-інтерпретатором `python -m pytest -q`;
   - створити каталог `build/`;
   - створити архів командою `python -m zipapp src -o build/hello.pyz -m "hello_app.__main__:main"`;
   - запустити архів `.venv`-інтерпретатором, надрукувати його фактичний stdout у лог і перевірити, що stdout дорівнює рівно `Hello World`.
5. Скрипти мають завершуватися ненульовим кодом після будь-якої невдалої команди або невідповідного виводу. Для порівняння виводу не додавай залежностей: використовуй засоби відповідної оболонки або стандартний модуль Python.
6. Не додавай pipeline чи цикли до команд перевірки, які виконуєш під час роботи агента.

## Очікувані файли

`pyproject.toml`, `requirements-dev.txt`, `tests/test_calc.py`, `ci.sh`, `ci.cmd`. Після виконання скрипту також з'являється локальний `.venv/` та `build/hello.pyz`; ці артефакти не комітяться.

## Приклад входу та результат

**Вхід:** пакет `src/hello_app/` з `main()` і `add`, Python 3.12+.  
**Очікуваний результат:** `python -m pytest -q` успішний; zipapp з каталогу `src` запускається, його фактичний вивід `Hello World` з'являється в логі перед порівнянням; помилка будь-якого кроку завершує скрипт ненульовим кодом.

## Перевірки

PowerShell: не запускай `.venv`-інтерпретатор або `ci.cmd` через оператор виклику `&`. З кореня репозиторію використовуй `cmd.exe /d /c`:

```powershell
python -m venv .venv
cmd.exe /d /c '.\.venv\Scripts\python.exe -m pip install -r requirements-dev.txt'
cmd.exe /d /c '.\.venv\Scripts\python.exe -m pytest -q'
New-Item -ItemType Directory -Force build
cmd.exe /d /c '.\.venv\Scripts\python.exe -m zipapp src -o build\hello.pyz -m "hello_app.__main__:main"'
cmd.exe /d /c '.\.venv\Scripts\python.exe build\hello.pyz'
cmd.exe /d /c '.\ci.cmd'
```

Перевір, що остання команда виводить рівно `Hello World`. Скрипт `ci.cmd` має автоматично перевіряти це порівняння та повертати ненульовий код при розбіжності.

## Типова помилка

**Помилка:** pytest не знаходить `hello_app`.  
**Виправлення:** звір `pyproject.toml` — `pythonpath = ['src']`, а `testpaths = ['tests']`; запускай pytest саме інтерпретатором `.venv`. Якщо завантаження залежності не вдалося, повідом про помилку; не встановлюй її глобально.
