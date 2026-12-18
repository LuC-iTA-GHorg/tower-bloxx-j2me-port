@echo off
rem Collects in dist\ everything needed to play (run build.bat first): towerbloxx.exe, SDL2.dll and your JAR.
setlocal
set "GAME_ROOT=%~dp0."
set "GAME_NAME=towerbloxx"
set "GAME_TITLE=Tower Bloxx"
call "%~dp0engine\tools\make_dist.bat"
exit /b %ERRORLEVEL%
