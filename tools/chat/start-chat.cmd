@echo off
chcp 65001 >nul
setlocal EnableExtensions
cd /d "%~dp0"
title dsh-chat local chat

where node >nul 2>nul
if errorlevel 1 goto no_node

if not defined GITHUB_TOKEN if not defined CHAT_GITHUB_TOKEN if not defined CHAT_TOKEN_FILE if not exist "%~dp0token.txt" goto no_token

set "port=%CHAT_PORT%"
if not defined port set "port=3210"

echo Starting local chat tool on port %port% ...
start "" /b powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 3; Start-Process 'http://127.0.0.1:%port%/'"
node "%~dp0server.js"
set "exit_code=%errorlevel%"
if not "%exit_code%"=="0" goto failed
goto done

:no_node
echo [ERROR] Node.js not found. Install Node.js 18+ from https://nodejs.org/
pause
exit /b 1

:no_token
echo [ERROR] token.txt not found in this folder:
echo   %~dp0
echo Put one line with your GitHub token into token.txt
pause
exit /b 1

:failed
echo.
echo Service exited with code %exit_code%. See the messages above.
pause

:done
endlocal
