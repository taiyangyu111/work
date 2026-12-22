@echo off
setlocal
cd /d "%~dp0"
chcp 65001 >nul
echo Starting the Spark development container...
call npx --yes --prefer-offline @devcontainers/cli@0.92.0 up --workspace-folder . --mount-workspace-git-root false
if errorlevel 1 goto failed

echo.
echo Running the check in the driver container...
docker compose exec -T driver python3 -u 20244080109_叶翰洋_exp08.py
if errorlevel 1 goto failed

echo.
echo Master Web UI: http://127.0.0.1:8080/
echo Press any key to stop the EXP08 cluster after the demo.
pause >nul
docker compose down
exit /b %errorlevel%

:failed
echo Check Docker Desktop, Node.js and port 8080. See the error above.
pause
exit /b 1
