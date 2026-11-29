@echo off
rem Software-Architector CLI launcher for PowerShell/cmd. Finds a real Python 3.9+: python3 is often a Store stub.
setlocal
set "S=%~dp0..\scripts\bv.py"
rem hooks run guard.py, as bin/bv does: they fire on every tool call and skip the imports of the CLI
if /i "%~1"=="hook" set "S=%~dp0..\scripts\guard.py"
rem the version check runs the interpreter for real: a Store stub fails it, an old Python answers 1
for %%P in ("py -3" "python3" "python") do (
  %%~P -c "import sys; sys.exit(sys.version_info < (3, 9))" >nul 2>nul && (set "PY=%%~P" & goto :run)
)
echo bv: Python 3.9+ is required (none of py, python3, python was found) 1>&2
exit /b 1
:run
if /i "%~1"=="hook" goto :hook
%PY% "%S%" %*
exit /b %errorlevel%
:hook
%PY% "%S%" %2
exit /b %errorlevel%
