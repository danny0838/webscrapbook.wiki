:: Drop a file to this cmd to open with Firefox via jar: protocol
@echo off
chcp 65001
set BROWSER="firefox"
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
    start "" %BROWSER% -private-window !S!
)
endlocal
