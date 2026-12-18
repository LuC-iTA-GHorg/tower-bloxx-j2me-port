@echo off
rem Builds Tower Bloxx for Windows with the J2ME engine (submodule engine\): build\towerbloxx.exe
rem   build.bat [debug^|clean^|msvc]
rem First time: git submodule update --init
rem Needs YOUR copy of the game: Tower-Bloxx_J2ME_EN_Digital-Chocolate-Inc-v1522.jar (version 1.5.22, English) in
rem this folder, or in the folder GAME_DATA. Its SHA-256 is checked. The engine translates the classes of the JAR to
rem C in build\gen and compiles them; build\ is generated and must not be published. Details: engine\build.bat
setlocal EnableDelayedExpansion
set "GAME_ROOT=%~dp0."
if not exist "%~dp0engine\build.bat" (
	echo engine\ is empty: run  git submodule update --init
	exit /b 1
)
set "JAR_NAME=Tower-Bloxx_J2ME_EN_Digital-Chocolate-Inc-v1522.jar"
set "JAR_SHA256=7aebc77593a68e8bf58ce6e633c2e3bc4fae0d873eb909a64628bb293f920cf0"
for %%A in (%*) do if /i "%%~A"=="clean" goto :engine
set "DATA=%GAME_DATA%"
if "%DATA%"=="" set "DATA=%~dp0"
if "%DATA:~-1%"=="\" set "DATA=%DATA:~0,-1%"
set "GAME_JAR=%DATA%\%JAR_NAME%"
if not exist "!GAME_JAR!" (
	echo.
	echo The game was not found: !GAME_JAR!
	echo Copy your own %JAR_NAME% into this folder, or set GAME_DATA to the folder that contains it.
	exit /b 1
)
set "HASH="
for /f "skip=1 tokens=*" %%H in ('%SystemRoot%\System32\certutil.exe -hashfile "!GAME_JAR!" SHA256') do if not defined HASH set "HASH=%%H"
set "HASH=!HASH: =!"
if /i not "!HASH!"=="%JAR_SHA256%" (
	echo.
	echo !GAME_JAR! is not version 1.5.22 English of the game ^(SHA-256 !HASH!, expected %JAR_SHA256%^).
	exit /b 1
)
set "GAME_NAME=towerbloxx"
set "GAME_MIDLET=House"
rem Version information of towerbloxx.exe (the name, vendor, version and icon of the game come from the JAR manifest)
set "GAME_VERSION=0.1.0"
set "GAME_COPYRIGHT=Port copyright 2026 its author, all rights reserved"

:engine
call "%~dp0engine\build.bat" %*
exit /b %ERRORLEVEL%
