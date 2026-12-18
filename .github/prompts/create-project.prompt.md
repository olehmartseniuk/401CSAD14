---
description: Створює пакет hello у src-layout, базовий README та правила Git.
---

# `create-project`

## Передумови

Команда `git-init` завершилася успішно. Назва проєкту — `hello`, пакет — `hello_app`.

## Дії

1. Прочитай `.github/skills/repo-layout/SKILL.md` і дотримуйся його.
2. Створи каталоги `src/hello_app/`, `tests/`, `docs/`.
3. Створи `src/hello_app/__init__.py`, `src/hello_app/__main__.py` з `main()`, що друкує `Hello World`, та `src/hello_app/calc.py` з `add(a: int, b: int) -> int`.
4. Створи або доповни README, `.gitattributes` і `.gitignore` без перезапису несуміжного вмісту та дублікатів.

## Очікувані файли

`src/hello_app/__init__.py`, `src/hello_app/__main__.py`, `src/hello_app/calc.py`, `README.md`, `.gitattributes`, `.gitignore`; каталоги `tests/`, `docs/`.

## Перевірки

У PowerShell виконай окремі команди:

```powershell
$env:PYTHONPATH = "src"
python -m hello_app
Select-String -Path .gitignore -Pattern '^[.]venv/$','^build/$'
```

Очікуваний stdout — рівно `Hello World`, а обидва правила мають бути в `.gitignore`.

## Повідомлення про помилку

Якщо запуск пакета не вдається, повідом: `Помилка етапу create-project: пакет hello_app не запускається з src; перевірте структуру src/hello_app та PYTHONPATH.` Зупинись і не переходь до налаштування збірки.
