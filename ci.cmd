@echo off
setlocal

python -m venv .venv
if errorlevel 1 exit /b %errorlevel%
.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
if errorlevel 1 exit /b %errorlevel%
.venv\Scripts\python.exe -m pytest -q
if errorlevel 1 exit /b %errorlevel%
if not exist build mkdir build
.venv\Scripts\python.exe -m zipapp src -o build\hello.pyz -m "hello_app.__main__:main"
if errorlevel 1 exit /b %errorlevel%
.venv\Scripts\python.exe -c "import subprocess, sys; p = subprocess.run([sys.executable, 'build\\hello.pyz'], capture_output=True, text=True); print(p.stdout, end=''); sys.exit(0 if p.stdout == 'Hello World\n' and p.stderr == '' else 1)"
exit /b %errorlevel%
