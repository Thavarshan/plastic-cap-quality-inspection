@echo off
setlocal
cd /d "%~dp0"

set "NO_PAUSE="
if /i "%~1"=="--no-pause" set "NO_PAUSE=1"

echo ============================================
echo Plastic Cap Quality Inspection - Setup
echo ============================================
echo.

set "PYTHON_CMD="
where py >nul 2>nul
if not errorlevel 1 (
    py -3.15 -c "import sys; raise SystemExit(0 if sys.version_info >= (3, 12) else 1)" >nul 2>nul
    if not errorlevel 1 set "PYTHON_CMD=py -3.15"
)
if not defined PYTHON_CMD (
    where py >nul 2>nul
    if not errorlevel 1 (
        py -3 -c "import sys; raise SystemExit(0 if sys.version_info >= (3, 12) else 1)" >nul 2>nul
        if not errorlevel 1 set "PYTHON_CMD=py -3"
    )
)
if not defined PYTHON_CMD (
    where python >nul 2>nul
    if not errorlevel 1 (
        python -c "import sys; raise SystemExit(0 if sys.version_info >= (3, 12) else 1)" >nul 2>nul
        if not errorlevel 1 set "PYTHON_CMD=python"
    )
)
if not defined PYTHON_CMD goto :no_python

echo Using Python:
%PYTHON_CMD% --version
echo.

set "VENV_PY=.venv\Scripts\python.exe"
if not exist "%VENV_PY%" goto :create_venv
"%VENV_PY%" -c "import sys; raise SystemExit(0 if sys.version_info >= (3, 12) else 1)" >nul 2>nul
if errorlevel 1 goto :create_venv
goto :install

:create_venv
if exist ".venv" (
    echo Removing old or incomplete virtual environment...
    rmdir /s /q ".venv"
    if exist ".venv" goto :venv_failed
)
echo Creating virtual environment in .venv ...
%PYTHON_CMD% -m venv .venv
if errorlevel 1 goto :venv_failed
if not exist "%VENV_PY%" goto :venv_failed

:install
echo Upgrading pip...
"%VENV_PY%" -m pip install --upgrade pip
if errorlevel 1 goto :pip_failed

echo Installing requirements...
"%VENV_PY%" -m pip install -r requirements.txt
if errorlevel 1 goto :pip_failed

echo Checking packages...
"%VENV_PY%" -c "import cv2, numpy, matplotlib, pandas, nbconvert, notebook, ipykernel" >nul 2>nul
if errorlevel 1 goto :pip_failed

echo.
echo Setup complete.
echo Run run.bat to execute the notebook demo.
if not defined NO_PAUSE pause
exit /b 0

:no_python
echo ERROR: Python 3.12 or newer was not found.
echo Install Python 3.15 from https://www.python.org/downloads/
echo Select "Add python.exe to PATH" during installation.
if not defined NO_PAUSE pause
exit /b 1

:venv_failed
echo ERROR: Could not create the virtual environment.
echo Check that Python 3.15 is installed correctly.
echo Delete the .venv folder and try again.
if not defined NO_PAUSE pause
exit /b 1

:pip_failed
echo ERROR: Could not install or load the Python packages.
echo Check your internet connection and read the message above.
echo Delete the .venv folder and run setup.bat again.
if not defined NO_PAUSE pause
exit /b 1
