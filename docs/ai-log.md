# Журнал роботи з AI

## Запит

Підготувати в репозиторії `401CSAD14` на гілці `develop` лише AI-агента GitHub Copilot для генерації з нуля Python-проєкту `hello`: manifest, три skills, шість commands і документацію. Вказано цільову структуру `src-layout`, `venv`, pytest, zipapp і GitHub Actions matrix. Код програми, `pyproject.toml` і тести на цьому етапі створювати заборонено.

Студент: Марценюк Олег Андрійович, КІ-401, №14 у списку, варіант 2.

## Створено

- Manifest агента `.github/agents/python-build.agent.md`.
- Skills `repo-layout`, `venv-pytest`, `actions-matrix`.
- Commands `git-init`, `create-project`, `create-build`, `create-actions`, `check`, `init`.
- Документацію `docs/architecture.md`, `docs/usage.md`, `docs/ai-log.md`.
- Оновлений кореневий `README.md`.

Цільовий код застосунку, `pyproject.toml`, тести, скрипти збірки і workflow не створювались.

## Ухвалені рішення

- `init` виконує етапи послідовно й зупиняється на першій помилці.
- Правила `.gitignore` додаються ідемпотентно; `.venv/` і `build/` ігноруються.
- Для CI зафіксовано Python `3.12.10`; залежність pytest має бути з точною версією.
- Zipapp збирається стандартним `zipapp` з `src`, точка входу — `hello_app.__main__:main`.
- Агент не видаляє файли, не переписує Git-історію, не публікує зміни примусово і не встановлює пакети поза `.venv`.
- Copilot CLI запускає кастомного агента через `--agent`; його документація цього build зазначає, що файли `.github/prompts/*.prompt.md` не доступні як CLI slash-команди. У документації використано явну інструкцію CLI прочитати prompt-файл.
