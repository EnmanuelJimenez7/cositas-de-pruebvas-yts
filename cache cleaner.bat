@echo off
setlocal EnableExtensions

rem N3XUS user cache cleanup. No administrator rights required.
rem Removes only current-user temporary files and GPU shader caches.

if not defined LOCALAPPDATA (
    echo Local app data folder was not found.
    exit /b 1
)

echo Clearing current-user temporary files...
if exist "%LOCALAPPDATA%\Temp\*" del /f /q "%LOCALAPPDATA%\Temp\*" >nul 2>&1
for /d %%D in ("%LOCALAPPDATA%\Temp\*") do rd /s /q "%%~fD" >nul 2>&1

echo Clearing Direct3D shader cache...
call :ClearCache "%LOCALAPPDATA%\D3DSCache"

echo Clearing NVIDIA shader caches...
call :ClearCache "%LOCALAPPDATA%\NVIDIA\DXCache"
call :ClearCache "%LOCALAPPDATA%\NVIDIA\GLCache"
call :ClearCache "%LOCALAPPDATA%\NVIDIA Corporation\NV_Cache"

echo Clearing AMD shader caches...
call :ClearCache "%LOCALAPPDATA%\AMD\DxCache"
call :ClearCache "%LOCALAPPDATA%\AMD\DxcCache"

echo Cleanup finished. Files currently in use may remain until their apps close.
exit /b 0

:ClearCache
if exist "%~1" rd /s /q "%~1" >nul 2>&1
exit /b 0
