---
name: repo-layout
description: Створення структури Python-проєкту hello у src-layout і базових файлів репозиторію.
---

# Структура репозиторію

## Вхід

Назва проєкту і назва пакета. Для цього завдання: проєкт `hello`, пакет `hello_app`.

## Дії

1. Перевір наявні файли, не перезаписуй їх без необхідності та створи відсутні каталоги:
   - `src/hello_app/`
   - `tests/`
   - `docs/`
2. Створи `src/hello_app/__init__.py`.
3. Створи `src/hello_app/__main__.py` із функцією `main()`, яка виводить рівно `Hello World`, і стандартним блоком запуску модуля.
4. Створи `src/hello_app/calc.py` з `add(a: int, b: int) -> int`.
5. Створи або акуратно доповни кореневий `README.md` описом проєкту та запуску.
6. Створи або доповни `.gitattributes` правилами:

   ```gitattributes
   * text=auto
   *.sh eol=lf
   *.cmd eol=crlf
   ```

7. Створи або доповни `.gitignore`, додаючи відсутні правила без дублікатів:

   ```gitignore
   .venv/
   build/
   dist/
   __pycache__/
   *.pyc
   .pytest_cache/
   *.egg-info/
   .coverage
   .vscode/
   .idea/
   .env
   ```

## Очікувані файли

`src/hello_app/__init__.py`, `src/hello_app/__main__.py`, `src/hello_app/calc.py`, `README.md`, `.gitattributes`, `.gitignore`; каталоги `tests/` і `docs/`. Тести, конфігурацію складання, скрипти й workflow створюють інші команди.

## Приклад входу та результат

**Вхід:** назва проєкту `hello`, пакет `hello_app`.  
**Очікуваний результат:** пакет у `src/hello_app/`, `main()` виводить `Hello World`, є функція додавання, README і правила Git збережені без дублікатів.

## Перевірки

Запусти з кореня репозиторію в PowerShell:

```powershell
$env:PYTHONPATH = "src"
python -m hello_app
```

Очікуваний вивід — `Hello World`. Перевір також наявність правил:

```powershell
Select-String -Path .gitignore -Pattern '^[.]venv/$','^build/$'
```

## Типова помилка

**Помилка:** `No module named hello_app`.  
**Виправлення:** переконайся, що існує `src/hello_app/__main__.py` і `PYTHONPATH` дорівнює `src` у поточному терміналі; потім повтори `python -m hello_app`.
