@echo off
setlocal
cd /d "%~dp0"
set "runtime="
if defined CONDA_PREFIX call :check "%CONDA_PREFIX%\python.exe"
if not defined runtime if exist "%USERPROFILE%\.conda\environments.txt" (
    for /f "usebackq delims=" %%D in ("%USERPROFILE%\.conda\environments.txt") do (
        if not defined runtime call :check "%%D\python.exe"
    )
)
if defined runtime (
    "%runtime%" app.py %*
    goto done
)
where py >nul 2>&1
if errorlevel 1 (
    python app.py %*
) else (
    py -3 app.py %*
)
:done
if errorlevel 1 (
    echo Please use Python 3.10 or newer and check the error above.
    pause
)
exit /b

:check
if not exist "%~1" exit /b
"%~1" -c "import sys; sys.exit(sys.version_info < (3,10))" >nul 2>&1
if not errorlevel 1 set "runtime=%~1"
exit /b
