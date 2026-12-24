@echo off
rem Runs uninstall.sh from PowerShell or CMD. Same options: see uninstall.cmd --help
call "%~dp0lib\git-bash.cmd" uninstall.sh %*
exit /b %errorlevel%
