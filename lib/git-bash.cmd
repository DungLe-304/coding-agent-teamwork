@echo off
rem Used by install.cmd and uninstall.cmd: git-bash.cmd <script> [arguments]
rem Runs a script of this repo in Git Bash, which comes with Git for Windows.
setlocal

rem The usual folders first, then the git on the PATH. Never a plain "bash": that one
rem may start WSL, which has its own home folder.
set "GIT_BASH="
call :try "%ProgramFiles%\Git\bin\bash.exe"
call :try "%ProgramW6432%\Git\bin\bash.exe"
call :try "%LocalAppData%\Programs\Git\bin\bash.exe"
if not defined GIT_BASH for /f "delims=" %%G in ('git --exec-path 2^>nul') do call :try "%%~G\..\..\..\bin\bash.exe"
if not defined GIT_BASH (
  echo error: Git Bash was not found. Install Git for Windows from https://git-scm.com/download/win 1>&2
  echo        and run this again in a new window. 1>&2
  exit /b 1
)

rem The tools keep their settings in USERPROFILE. HOME can be another folder.
set "HOME=%USERPROFILE%"

rem The script name is relative, so no Windows path has to be translated for Bash.
cd /d "%~dp0.." || exit /b 1
"%GIT_BASH%" %*
exit /b %errorlevel%

:try
if not defined GIT_BASH if exist "%~1" set "GIT_BASH=%~f1"
exit /b 0
