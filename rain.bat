@echo off
setlocal
cd /d "%~dp0"
set "UV_PROJECT_ENVIRONMENT=%USERPROFILE%\.envs\Weather"
echo ===== %date% %time% =====>> rain.log
uv run --frozen rain.py >> rain.log 2>&1
exit /b %ERRORLEVEL%
