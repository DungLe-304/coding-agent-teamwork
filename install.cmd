@echo off
rem Runs install.sh from PowerShell or CMD. Same options: see install.cmd --help
call "%~dp0lib\git-bash.cmd" install.sh %*
exit /b %errorlevel%
