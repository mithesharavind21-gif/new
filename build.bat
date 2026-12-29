@echo off
setlocal
cd /d "%~dp0"
set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
if not exist "%VSWHERE%" goto novs
pushd "%ProgramFiles(x86)%\Microsoft Visual Studio\Installer"
for /f "delims=" %%i in ('.\vswhere.exe -latest -products * -find "**\CMake\bin\cmake.exe"') do set "CMAKE=%%i"
popd
if not defined CMAKE goto novs
"%CMAKE%" -B build -DCMAKE_MSVC_RUNTIME_LIBRARY=MultiThreaded || goto failed
"%CMAKE%" --build build --config Release || goto failed
echo.
echo Done: build\Release\SmoothScale.exe
explorer build\Release
pause
exit /b 0
:novs
echo Install Visual Studio 2022 with "Desktop development with C++", then run this again.
pause
exit /b 1
:failed
echo Build failed. Copy the first error shown above.
pause
exit /b 1
