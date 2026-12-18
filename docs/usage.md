# Використання агента і локальна перевірка

## Передумови

Потрібні Git, Python 3.12+ і Copilot CLI або сумісний GitHub Copilot клієнт. Усі команди запускати з кореня репозиторію. Під час `init` залежності ставляться лише до локального `.venv`.

## Запуск у PowerShell

Запустити інтерактивну сесію з потрібним агентом:

```powershell
copilot --agent python-build
```

У сесії передати агенту вказівку виконати `.github/prompts/init.prompt.md`. Для одноразового запуску:

```powershell
copilot --agent python-build -p "Read .github/prompts/init.prompt.md and follow it."
```

У цьому build Copilot CLI підтримує запуск агента через `--agent`, але не завантажує `.github/prompts/*.prompt.md` як slash-команди. Тому передавай prompt-файл агенту явною вказівкою прочитати його. У клієнті, який підтримує repository prompt files, відкрий команду `init` з `.github/prompts/init.prompt.md`.

## Запуск у Git Bash

З кореня репозиторію запусти ті самі команди CLI:

```bash
copilot --agent python-build
```

Або передай інструкцію запуску одноразово:

```bash
copilot --agent python-build -p "Read .github/prompts/init.prompt.md and follow it."
```

## Локальна перевірка результату на Windows

Після успішного `init` у PowerShell виконай команди окремо:

```powershell
.\.venv\Scripts\python.exe -m pytest -q
.\.venv\Scripts\python.exe build\hello.pyz
git status --short --branch
git ls-files -- .venv build
```

Очікування: pytest завершується успішно; zipapp виводить `Hello World`; команда `git ls-files` не виводить відстежуваних файлів.

У Git Bash:

```bash
.venv/Scripts/python.exe -m pytest -q
.venv/Scripts/python.exe build/hello.pyz
git status --short --branch
git ls-files -- .venv build
```

Windows-шляхи всередині Git Bash можуть прийматися у формі `Scripts/python.exe`; якщо Git Bash не знаходить інтерпретатор, виконай перевірки в PowerShell, не змінюючи системний Python.

## Створення середовища і скрипти

Якщо треба вручну відтворити локальний build після `init`, у PowerShell:

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
.\ci.cmd
```

`ci.cmd` сам створює `.venv`, ставить pytest у нього, запускає тести, збирає та перевіряє zipapp. У Git Bash скрипт для Unix-сумісних runner-ів:

```bash
./ci.sh
```

Скрипти мають повертати ненульовий код при помилці. Не встановлюй залежності системним `pip`.

## Перевірка через Python

Для швидкої перевірки пакета до створення архіву в PowerShell:

```powershell
$env:PYTHONPATH = "src"
python -m hello_app
```

Вивід — `Hello World`. У Git Bash:

```bash
PYTHONPATH=src python -m hello_app
```

Після створення проєкту основні перевірки запускай через `.venv` та `ci.sh`/`ci.cmd`.
