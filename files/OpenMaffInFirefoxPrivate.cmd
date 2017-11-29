::
:: Drop files to this cmd to open with Firefox via jar: protocol
::
:: Version: 1.0.3
:: Author: Danny Lin
:: License: MIT
::
@echo off
chcp 65001
set CMD="" "firefox"

:: define ZIPCMD if 7z is available
if not defined ZIPCMD call :check_app "7z"
if not defined ZIPCMD call :check_app "%ProgramFiles%\7-Zip\7z.exe"
if not defined ZIPCMD call :check_app "%ProgramFiles%(x86)\7-Zip\7z.exe"

:: We'd have an issue for special chars like "(" ")" "^" "&"
:: if we simply pass %* to for...in()
set ARGS=%*
setlocal EnableDelayedExpansion
for %%F in (!ARGS!) do (
  :: endlocal temporarily to avoid missing of "!" in %%F
  endlocal
  set F=%%~F
  set F1=%%F
  setlocal EnableDelayedExpansion
  if defined ZIPCMD (
    for /F "delims=" %%S in ('"!ZIPCMD! !F1!"') do (
      endlocal
      set S=%%S
      setlocal EnableDelayedExpansion
      :: check whether this is a valid line for directory
      if "!S:~13,1!" == ":" if "!S:~20,1!" == "D" (
        :: "^!" escapes "!" in double quotes (normally "^^!" escapes "!")
        set "S=jar:file:///!F!^!/!S:~53!/index.html"
        :: replace "%" with "%25" ("%%" escapes "%")
        set "S=!S:%%=%%25!"
        :: replace "#" with "%23" ("%%" escapes "%")
        set "S=!S:#=%%23!"
        start !CMD! -private-window "!S!"
      )
    )
  ) else (
    :: "^!" escapes "!" in double quotes (normally "^^!" escapes "!")
    set "S=jar:file:///!F!^!/"
    :: replace "%" with "%25" ("%%" escapes "%")
    set "S=!S:%%=%%25!"
    :: replace "#" with "%23" ("%%" escapes "%")
    set "S=!S:#=%%23!"
    start !CMD! -private-window "!S!"
  )
)
endlocal
exit /b

:check_app
set PASS=1
where %1 >nul 2>nul
if not %errorlevel% == 0 if not exist %1 set PASS=0
if %PASS% == 1 set ZIPCMD=%1 l "-x!*\*"
exit /b
