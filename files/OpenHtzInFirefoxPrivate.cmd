:: Drop a file to this cmd to open with Firefox via jar: protocol
@echo off
chcp 65001
set EXE="firefox"
set ARGS=%*
setlocal EnableDelayedExpansion
for %%F in (!ARGS!) do (
    endlocal
    start "" "%EXE%" -private-window jar:file:///%%F!/index.html
    setlocal
)
endlocal
