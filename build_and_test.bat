@echo off
setlocal
pushd "%~dp0" || exit /b 1

where cmake >nul 2>&1
if errorlevel 1 goto :tools_missing
where ninja >nul 2>&1
if errorlevel 1 goto :tools_missing
where g++ >nul 2>&1
if errorlevel 1 goto :tools_missing
where windeployqt >nul 2>&1
if errorlevel 1 goto :tools_missing

for %%I in (windeployqt.exe) do set "DEPLOYQT=%%~$PATH:I"
for %%I in ("%DEPLOYQT%") do set "QT_PREFIX=%%~dpI.."

echo Building OS Chat System...
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release "-DCMAKE_PREFIX_PATH=%QT_PREFIX%" -DCMAKE_CXX_COMPILER=g++
if errorlevel 1 goto :failed
cmake --build build
if errorlevel 1 goto :failed

ctest --test-dir build --output-on-failure --timeout 30
if errorlevel 1 goto :failed

if not exist "dist" mkdir "dist"
if errorlevel 1 goto :failed
copy /Y "build\OSChatGUI.exe" "dist\OSChatGUI.exe" >nul
if errorlevel 1 goto :failed
copy /Y "build\OSChatTests.exe" "dist\OSChatTests.exe" >nul
if errorlevel 1 goto :failed
"%DEPLOYQT%" --release --compiler-runtime "dist\OSChatGUI.exe"
if errorlevel 1 goto :failed

echo Build, tests and deployment succeeded.
if /I "%~1"=="--no-launch" goto :done
start "" "%~dp0dist\OSChatGUI.exe"
:done
popd
endlocal
exit /b 0

:tools_missing
echo Please add CMake, Ninja, the Qt MinGW compiler and Qt bin to PATH.
echo The Qt bin directory must contain windeployqt.exe.
:failed
popd
endlocal
exit /b 1
