#!/usr/bin/env bash
set -e

python -m venv .venv
.venv/bin/python -m pip install -r requirements-dev.txt
.venv/bin/python -m pytest -q
mkdir -p build
.venv/bin/python -m zipapp src -o build/hello.pyz -m "hello_app.__main__:main"
.venv/bin/python -c "import subprocess, sys; p = subprocess.run([sys.executable, 'build/hello.pyz'], capture_output=True, text=True); print(p.stdout, end=''); sys.exit(0 if p.stdout == 'Hello World\n' and p.stderr == '' else 1)"
