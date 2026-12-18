@echo off
rem Builds Tower Bloxx with the J2ME engine (submodule engine\). Work in progress: the engine has no build yet.
rem First time: git submodule update --init
setlocal
set "GAME_ROOT=%~dp0."
if not exist "%~dp0engine\build.bat" (
	echo engine\build.bat not found: run  git submodule update --init  or wait for the engine build to exist
	exit /b 1
)
call "%~dp0engine\build.bat" tower %*
