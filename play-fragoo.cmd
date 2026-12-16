@echo off
rem Plays Fragoo on Windows: downloads the newest version when there is one,
rem then starts it. "play-fragoo beta" plays the newest test version instead.
rem Everything it makes is in the folder "fragoo" beside this file.
setlocal
title Fragoo
set "REPO=https://github.com/siverson914/fragoo-releases/releases"
set "FROM=%REPO%/latest/download"
set "NAME=current"
if /i "%~1"=="beta" set "FROM=%REPO%/download/beta"
if /i "%~1"=="beta" set "NAME=beta"
set "BOX=%~dp0fragoo"
set "GAME=%BOX%\%NAME%"
if not exist "%BOX%\user" mkdir "%BOX%\user"
set "HAVE=none"
set "NEWEST="
if exist "%GAME%\version.txt" set /p HAVE=<"%GAME%\version.txt"
echo Fragoo: looking for a new version ...
curl.exe -fsSL --max-time 15 -o "%BOX%\newest.txt" "%FROM%/version.txt" 2>nul
if errorlevel 1 goto offline
set /p NEWEST=<"%BOX%\newest.txt"
if "%NEWEST%"=="%HAVE%" goto start
echo Fragoo: downloading %NEWEST% ...
if exist "%GAME%.new" rmdir /s /q "%GAME%.new"
mkdir "%GAME%.new"
curl.exe -fL --progress-bar -o "%BOX%\download.zip" "%FROM%/fragoo-windows.zip"
if errorlevel 1 goto failed
"%SystemRoot%\System32\tar.exe" -xf "%BOX%\download.zip" -C "%GAME%.new"
if errorlevel 1 goto failed
if exist "%GAME%" rmdir /s /q "%GAME%"
move "%GAME%.new" "%GAME%" >nul
if errorlevel 1 goto failed
goto start
:offline
echo Fragoo: no answer from the internet.
goto start
:failed
echo Fragoo: the download failed. Is the game still open?
:start
if exist "%BOX%\newest.txt" del "%BOX%\newest.txt"
if exist "%BOX%\download.zip" del "%BOX%\download.zip"
if not exist "%GAME%\frag.exe" goto nogame
set /p HAVE=<"%GAME%\version.txt"
echo Fragoo: starting %HAVE%
cd /d "%GAME%"
frag.exe -- --play --user "%BOX:\=/%/user" --settings-file "%BOX:\=/%/user/settings.json"
if errorlevel 1 pause
exit /b
:nogame
echo Fragoo: there is no game here yet. Try again with internet.
pause
