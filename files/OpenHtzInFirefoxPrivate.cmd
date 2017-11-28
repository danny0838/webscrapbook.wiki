::
:: Drop files to this cmd to open with Firefox via jar: protocol
::
:: Version: 1.0.1
:: Author: Danny Lin
:: License: MIT
::
@echo off
chcp 65001
set CMD="" "firefox"
set ARGS=%*
setlocal EnableDelayedExpansion
for %%F in (!ARGS!) do (
    :: DisableDelayedExpansion temporarily to avoid missing of "!" in %%F  
    setlocal DisableDelayedExpansion
    set S=%%F
    setlocal EnableDelayedExpansion
    :: replace "\" with "/"
    set S=!S:\=/!
    :: replace "#" with "%23" ("%%" escapes "%")
    set S=!S:#=%%23!
    :: remove double quotes
    set S=!S:"=!
    :: "^!" escapes "!" in double quotes (normally "^^!" escapes "!")
    set S="jar:file:///!S!^!/index.html"
    start !CMD! -private-window !S!
)
