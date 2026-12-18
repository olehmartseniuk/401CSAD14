# 401CSAD14 — Python Build Agent

**Студент:** Марценюк Олег Андрійович<br>
**Група:** КІ-401<br>
**№ у списку:** 14<br>
**Варіант:** 2 (14 за модулем 6)

У репозиторії підготовлено AI-агента GitHub Copilot, який за командою `init` створює працездатний Python-проєкт `hello` у `src-layout`: із середовищем `venv`, тестами `pytest`, скриптами перевірки та виконуваним архівом `build/hello.pyz`. На цьому етапі збережено лише агента, його skills і команди та документацію; файли програми, `pyproject.toml` і тести агент створюватиме під час `init`.

## Запуск агента

З кореня репозиторію відкрийте сесію Copilot CLI з агентом:

```powershell
copilot --agent python-build
```

Файл команди `init` розташований у `.github/prompts/init.prompt.md`. У CLI, який не завантажує файли `.github/prompts` як slash-команди, передайте агенту вказівку прочитати цей файл:

```powershell
copilot --agent python-build -p "Read .github/prompts/init.prompt.md and follow it."
```

Деталі запуску в PowerShell і Git Bash та локальної перевірки описані в [`docs/usage.md`](docs/usage.md). Архітектура — у [`docs/architecture.md`](docs/architecture.md).

## Проєкт hello

Пакет `hello_app` розміщено в `src/hello_app/`. Для запуску з кореня репозиторію:

```powershell
$env:PYTHONPATH = "src"
python -m hello_app
```
