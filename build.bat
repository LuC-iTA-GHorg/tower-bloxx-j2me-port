@echo off
rem Builds Tower Bloxx for Windows with the J2ME engine (submodule engine\): build\towerbloxx.exe
rem Easiest: drag your own copy of the game (a .jar file, with any name) and drop it on this file. Or put it in this
rem folder, or in the folder GAME_DATA, and start build.bat. It first says if that copy works with this port.
rem   build.bat [JAR file] [debug^|clean^|msvc]
rem The engine translates the classes of the JAR to C in build\gen and compiles them; build\ is generated and must not be
rem published. Details: engine\build.bat, engine\docs\JAR-CHECK.md; list of the tested copies: versions.txt
setlocal DisableDelayedExpansion
set BUILD_ARGS=%*
set "BUILD_DIR=%CD%"
set "GAME_ROOT=%~dp0."
set "GAME_NAME=towerbloxx"
set "GAME_TITLE=Tower Bloxx"
set "GAME_MIDLET=House"
set "GAME_FILES=r0 l0"
set "GAME_VERSIONS=%~dp0versions.txt"
rem Version information of towerbloxx.exe (the name, vendor, version and icon of the game come from the JAR manifest)
set "GAME_VERSION=0.1.0"
set "GAME_COPYRIGHT=Port copyright 2026 its author, all rights reserved"
set "RESULT=1"
rem A relative path: "call" would change a "%" or "^" in the name of this folder
cd /d "%~dp0"
if not exist engine\build.bat goto :no_engine
call engine\build.bat %*
set "RESULT=%ERRORLEVEL%"
goto :end

:no_engine
echo The folder engine\ is empty: "Download ZIP" on GitHub leaves it out. Get the port again with
echo   git clone --recursive https://github.com/LuC-iTA-GHorg/tower-bloxx-j2me-port.git
echo or, in a folder made by git clone, run  git submodule update --init

rem Started by a double click or a dropped file (cmd /c ""..."), the window would close before the answer can be read.
rem "exit" without /b: with a "&" in the path of the dropped file, cmd would run the rest of the path as a command.
:end
setlocal EnableDelayedExpansion
set "LINE=!cmdcmdline!"
if "!LINE:/c ""=!"=="!LINE!" exit /b %RESULT%
echo.
pause
exit %RESULT%
