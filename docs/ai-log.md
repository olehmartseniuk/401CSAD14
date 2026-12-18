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
- У початковій конфігурації CI було зафіксовано Python `3.12.10`; залежність pytest має бути з точною версією. Відмову від patch-фіксації зафіксовано нижче в журналі.
- Zipapp збирається стандартним `zipapp` з `src`, точка входу — `hello_app.__main__:main`.
- Агент не видаляє файли, не переписує Git-історію, не публікує зміни примусово і не встановлює пакети поза `.venv`.
- Copilot CLI запускає кастомного агента через `--agent`; його документація цього build зазначає, що файли `.github/prompts/*.prompt.md` не доступні як CLI slash-команди. У документації використано явну інструкцію CLI прочитати prompt-файл.

## Виправлення першого запуску CI

- **Помилка:** Windows job завершилася на кроці `Run Windows build`: PowerShell не розпізнав `ci.cmd`.
- **Причина:** у PowerShell запуск файла з поточного каталогу потребує явного відносного шляху; bare-команда `ci.cmd` не шукається в поточному каталозі. Через `fail-fast` інші ОС були скасовані після цієї помилки.
- **Виправлення:** Windows крок тепер запускає `.\ci.cmd`; у workflow задано `strategy.fail-fast: false`, тому збій однієї ОС не скасовує решту matrix. Оновлено actions на версії, що працюють із Node.js 24: checkout v5, setup-python v6, upload-artifact v5.
- **Діагностика:** `ci.sh` і `ci.cmd` тепер друкують фактичний stdout `build/hello.pyz` перед порівнянням з очікуваним `Hello World`. Перевірка `check` і відповідні skill/prompt забороняють голий виклик `ci.cmd` у PowerShell.
- **Локальна перевірка:** `cmd.exe /c .\ci.cmd` успішно запускає Windows build, проходить pytest і показує `Hello World`.

## Виправлення другого запуску CI

- **Помилка:** job `ubuntu-latest` завершилася на кроці `actions/setup-python@v6`: версію Python `3.12.10` не знайдено в локальному cache для Ubuntu 26.04.
- **Причина:** у workflow було зафіксовано конкретний patch-реліз, доступність якого відрізнялася між runner-ами; після оновлення Ubuntu runner цей реліз відсутній у його cache.
- **Виправлення:** workflow тепер задає Python `3.12` без patch-номера. `actions/setup-python` підбирає доступний patch-реліз гілки 3.12 для кожної ОС, тому конфігурація не залежить від одного patch-збірника в cache. Такий самий формат закріплено в skill `actions-matrix` і prompt `create-actions`; команда `check` відхиляє версію з patch-компонентом.

## Виправлення твердження про Node.js в upload-artifact

- **Попереднє твердження було хибним:** `actions/upload-artifact@v5` не працює на Node.js 24; його `action.yml` визначає `runs.using: node20`. Попередження job Windows було правильним.
- **Перевірка:** переглянув `action.yml` у `actions/upload-artifact` на GitHub для тегів `v5` і `v6`: у `v5` вказано `node20`, а у `v6` — `node24`.
- **Виправлення:** у `.github/workflows/ci.yml`, skill `actions-matrix` і prompt `create-actions` використовується `actions/upload-artifact@v6`; інструкції вимагають перевіряти `runs.using`, а не припускати сумісність за номером версії.

## Уточнення запуску локальних перевірок

- **Проблема:** PowerShell-середовище відхиляло запуск `.venv\Scripts\python.exe` та `ci.cmd` з оператором виклику `&`, тому локальні pytest, zipapp і перевірка секретів не були виконані під час попереднього `check`.
- **Виправлення інструкцій:** у `check`, `create-build`, skill `venv-pytest` і manifest агента задокументовано запуск із PowerShell через `cmd.exe /d /c`, наприклад `cmd.exe /d /c '.\.venv\Scripts\python.exe -m pytest -q'` і `cmd.exe /d /c '.\ci.cmd'`, без `&`. У `check` також зафіксовано продовження незалежних перевірок після помилки та обов'язкову повну таблицю результатів наприкінці.
- **Локальна перевірка за оновленим `check`:**

  | Перевірка | Результат |
  | --- | --- |
  | Обов'язкові файли | PASS — усі 14 шляхів існують |
  | pytest config і тест `test_basic_addition` | PASS — `pythonpath` вказує на `src`, `testpaths` на `tests`, тест присутній |
  | pytest у `.venv` | PASS — `1 passed` |
  | Запуск zipapp | PASS — stdout точно `Hello World`, код завершення 0 |
  | CI matrix та Windows-команда | PASS — рівно три ОС, `fail-fast: false`, Python `3.12`, Windows запускає `.\ci.cmd` |
  | `.gitignore` та відстеження артефактів | PASS — `.venv/` і `build/` ігноруються, `git ls-files -- .venv build` нічого не повернув |
  | Сканування секретів | PASS — збігів серед відстежуваних файлів немає; значення секретів не виводилися |
  | Git status | PASS — гілка `feature/init`; змінено лише цей manifest, два prompt-файли, skill і `docs/ai-log.md` |

## Зробити create-actions незалежним від мережі

- **Проблема:** повторний `init` зупинився на `create-actions`, оскільки інструкції вимагали щоразу завантажувати `action.yml` для перевірки `actions/upload-artifact`; середовище відхилило як URL-запит, так і `gh api`. Оркестратор не дійшов до `check`.
- **Виправлення:** у skill `actions-matrix` зафіксовано checkout v5, setup-python v6 і upload-artifact v6 як `node24` з датою перевірки 2026-12-18. Онлайн-перевірка стала необов'язковою; якщо мережа недоступна, агент фіксує попередження і продовжує за таблицею. Ту саму вимогу внесено в prompt `create-actions`, а `check` перевіряє зафіксовані версії локально й не залежить від мережі.
- **Повторний `init`:** `git-init`, `create-project`, `create-build` і `create-actions` пройшли. `create-actions` перевірено локально за workflow і таблицею версій; мережеву перевірку не запускали, оскільки вона необов'язкова.
- **Результати `check`:**

  | Перевірка | Результат |
  | --- | --- |
  | Обов'язкові файли | PASS — усі 14 шляхів існують |
  | pytest config і тест `test_basic_addition` | PASS — конфігурація та тест знайдені |
  | pytest у `.venv` | PASS — `1 passed` |
  | Запуск zipapp у `create-build` | PASS — `ci.cmd` надрукував рівно `Hello World` |
  | Повторний запуск zipapp у `check` | FAIL — середовище відхилило `cmd.exe /d /c '.\.venv\Scripts\python.exe build\hello.pyz'` через відсутність інтерактивного дозволу; команду не повторювали іншим способом |
  | CI matrix і локальна перевірка action-версій | PASS — одна job, три ОС, Python `3.12`, потрібні action-версії та Windows-команда; мережа не потрібна |
  | `.gitignore` та відстеження артефактів | PASS — `.venv/` і `build/` ігноруються, `git ls-files -- .venv build` порожній |
  | Сканування секретів | PASS — кандидатів серед відстежуваних файлів не знайдено |
  | Git status | PASS — зміни лише в skill, двох prompts та цьому журналі |

- **Підсумок:** `check` завершив усі незалежні перевірки, однак загальний результат етапу — FAIL через відхилений повторний запуск архіву. Попередній запуск `ci.cmd` у `create-build` перевірив і зібрав zipapp успішно. Коміт і push не виконувалися.
