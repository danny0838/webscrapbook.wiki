::
:: Drop files to this cmd to open with Firefox via jar: protocol
::
:: Version: 1.0.2
:: Author: Danny Lin
:: License: MIT
::
echo off
chcp 65001
set CMD="" "firefox"
set ZIP="7z"
set ARGS=%*

:: set %ZIPCMD% if 7z is available
where %ZIP% >nul 2>nul
if not %errorlevel% == 1 (
  set ZIPCMD=%ZIP% l "-x!*\*"
)

setlocal EnableDelayedExpansion
for %%F in (!ARGS!) do (
  :: endlocal temporarily to avoid missing of "!" in %%F
  endlocal
  set F=%%F
  setlocal EnableDelayedExpansion

  if not "!ZIPCMD!" == "" (
    for /F "delims=" %%S in ('^^"!ZIPCMD! !F!^^"') do (
      :: endlocal temporarily to avoid missing of "!" in %%S
      endlocal
      set S=%%S
      setlocal EnableDelayedExpansion

      :: check whether this is a valid line for directory
      set PASS=1
      if not "!S:~13,1!" == ":" set PASS=0
      if not "!S:~20,1!" == "D" set PASS=0
      if !PASS! == 1 (
        set S="jar:file:///!F!^!/!S:~53!/index.html"
        :: replace "\" with "/"
        set S=!S:\=/!
        :: replace "#" with "%23" ("%%" escapes "%")
        set S=!S:#=%%23!
        :: remove double quotes
        set S=!S:"=!
        set S="!S!"
        start !CMD! -private-window !S!
      )
    )
  ) else (
    :: replace "\" with "/"
    set S=!F:\=/!
    :: replace "#" with "%23" ("%%" escapes "%")
    set S=!S:#=%%23!
    :: remove double quotes
    set S=!S:"=!
    :: "^!" escapes "!" in double quotes (normally "^^!" escapes "!")
    set S="jar:file:///!S!^!/"
    start !CMD! -private-window !S!
  )
)
