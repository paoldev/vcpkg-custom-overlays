@echo off

rem Usage: update-registry-versions.bat vcpkg_dir [max 8 optional vcpkg params]

setlocal

if "%1" equ "" goto :usage
if not exist "%1\vcpkg.exe" goto :usage

set LOCAL_ROOT=%~dp0..

"%1\vcpkg.exe" --vcpkg-root="%1" --x-builtin-ports-root="%LOCAL_ROOT%\ports" --x-builtin-registry-versions-dir="%LOCAL_ROOT%\versions" x-add-version --all --verbose --skip-version-format-check %2 %3 %4 %5 %6 %7 %8 %9

goto :eof

:usage
echo.
echo Usage:
echo %~nx0 vcpkg_dir [max 8 optional vcpkg params]
echo.
echo vcpkg_dir MUST contain vcpkg.exe.
echo.
