@echo off
setlocal EnableDelayedExpansion

:: Remove any surrounding quotes from the input parameter
set "filePath=%~1"

if not exist "%filePath%" (
    echo Die Datei "%filePath%" existiert nicht!
    echo Bitte kontaktieren sie ihren Systemadministartor falls der Fehler persistent bleibt
    pause
    exit /b 1
)

set "found=0"

for /f "delims=" %%A in ('powershell -NoProfile -Command "Get-Content -Path '%filePath%' | Select-String -Pattern 'Amadeus Bahn|amadeus.com' -CaseSensitive | ForEach-Object { $_.Line }"') do (
    set "found=1"
)

echo Suche javaws.exe in Java Ordner

set "baseJavaFolder=%ProgramFiles%\Java"

set "javawsPath="

for /f "delims=" %%A in ('dir /b /s "%baseJavaFolder%\javaws.exe" 2^>nul') do (
    echo Found JWS at: %%A
    set "javawsPath=%%A"
    goto :found_JWS
)

echo Java javaws.exe konnte nicht in %ProgramFiles% gefunden werden!
pause
exit /b 1

:found_JWS
echo Suche javaws.exe in OpenWebStart Ordner
set "baseOWSFolder=%ProgramFiles%\OpenWebStart"

set "OWSjavawsPath="

for /f "delims=" %%A in ('dir /b /s "%baseOWSFolder%\javaws.exe" 2^>nul') do (
    echo Found OWS at: %%A
    set "OWSjavawsPath=%%A"
    goto :found_OWS
)

echo OpenWebStart javaws.exe konnte nicht in %ProgramFiles% gefunden werden!
pause
exit /b 1

:found_OWS

echo.
echo Selected paths:
echo JWS path: "%javawsPath%"
echo OWS path: "%OWSjavawsPath%"
echo File Path: "%filePath%"
echo.


if "%found%"=="1" (
    echo Start mit JWS
    start "" /b "%javawsPath%" "%filePath%"

) else (
    echo Start mit OWS
    start "" /b "%OWSjavawsPath%" "%filePath%"

)
exit /b 0