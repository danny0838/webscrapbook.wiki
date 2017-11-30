::
:: Drop files to this cmd to open with Firefox via jar: protocol
::
:: Version: 1.0.4
:: Author: Danny Lin
:: License: MIT
::
@echo off
chcp 65001
set CMD="" "firefox" -private-window
set ARGS=%*
setlocal EnableDelayedExpansion
for %%F in (!ARGS!) do (
  :: endlocal temporarily to avoid missing of "!" in %%F
  endlocal
  set F=%%~F
  setlocal EnableDelayedExpansion
  :: "^!" escapes "!" in double quotes (normally "^^!" escapes "!")
  set "S=jar:file:///!F!^!/index.html"
  :: replace "%" with "%25" ("%%" escapes "%")
  set "S=!S:%%=%%25!"
  :: replace "#" with "%23" ("%%" escapes "%")
  set "S=!S:#=%%23!"
  start !CMD! "!S!"
)
endlocal
