::
:: Drop files to this cmd to open with Firefox via jar: protocol
::
:: Version: 1.0.7
:: Author: Danny Lin
:: License: MIT
::
@echo off
chcp 65001
set CMD="" "firefox" -private-window

:: define ZIPCMD iff 7z is available
set "ZIPCMD="
if not defined ZIPCMD call :check_app 7z
if not defined ZIPCMD call :check_app "%ProgramFiles%\7-Zip\7z.exe"
if not defined ZIPCMD call :check_app "%ProgramFiles(x86)%\7-Zip\7z.exe"

:loop
set "F=%~1"
setlocal EnableDelayedExpansion
if defined ZIPCMD (
  for /F "delims=" %%S in ('"!ZIPCMD! "!F!""') do (
    endlocal
    set "S=%%S"
    setlocal EnableDelayedExpansion
    set "S=!S:~53!"
    :: replace "\" with "/"
    set "S=!S:\=/!"
    :: "^!" escapes "!" in double quotes (normally "^^!" escapes "!")
    set "U=jar:file:///!F!^!/!S!"
    :: replace "%" with "%25" ("%%" escapes "%")
    set "U=!U:%%=%%25!"
    :: replace "#" with "%23" ("%%" escapes "%")
    set "U=!U:#=%%23!"
    start !CMD! "!U!"
  )
) else (
  :: "^!" escapes "!" in double quotes (normally "^^!" escapes "!")
  set "U=jar:file:///!F!^!/"
  :: replace "%" with "%25" ("%%" escapes "%")
  set "U=!U:%%=%%25!"
  :: replace "#" with "%23" ("%%" escapes "%")
  set "U=!U:#=%%23!"
  start !CMD! "!U!"
)
endlocal
shift
if not "%~1" == "" goto loop
exit /b

:check_app
where %1 >nul 2>&1 || if not exist %1 exit /b
set "ZIPCMD=%1 l -ba -i!*\index.html"
exit /b
