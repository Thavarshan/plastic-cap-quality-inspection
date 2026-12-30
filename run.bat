@echo off
setlocal
cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    call setup.bat --no-pause
    if errorlevel 1 goto :failed
)

set "PY=.venv\Scripts\python.exe"

"%PY%" -c "import cv2, numpy, matplotlib, pandas, nbconvert, notebook, ipykernel" >nul 2>nul
if errorlevel 1 (
    echo The Python environment is incomplete. Running setup...
    call setup.bat --no-pause
    if errorlevel 1 goto :failed
)

echo.
echo Executing notebook...
"%PY%" -m jupyter nbconvert --to notebook --execute "plastic_cap_quality_inspection.ipynb" --output "plastic_cap_quality_inspection.executed.ipynb" --ExecutePreprocessor.timeout=120
if errorlevel 1 goto :notebook_failed

echo.
echo Notebook executed successfully.
echo Opening Jupyter Notebook. Close the Jupyter server window when you are done.
"%PY%" -m jupyter notebook "plastic_cap_quality_inspection.executed.ipynb"
if errorlevel 1 goto :jupyter_failed
exit /b 0

:failed
echo.
echo ERROR: Setup failed. Read the message above.
pause
exit /b 1

:notebook_failed
echo.
echo ERROR: The notebook did not finish.
echo Run setup.bat, then try run.bat again.
pause
exit /b 1

:jupyter_failed
echo.
echo ERROR: Jupyter did not start.
echo Run setup.bat, then try run.bat again.
pause
exit /b 1
