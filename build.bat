@echo off
rem build.bat           builds 1.0.0 and 2.0.0
rem build.bat 3.0.0     builds any other version
setlocal
cd /d "%~dp0"
if not defined NODE_DIR set "NODE_DIR=%LOCALAPPDATA%\mise\installs\node\26.8.2"
set "PATH=%NODE_DIR%;%PATH%"
if not exist node_modules\electron\package.json (call npm ci --no-audit --no-fund || exit /b 1)
if not exist node_modules\electron\dist\electron.exe (node node_modules\electron\install.js || exit /b 1)

if "%~1"=="" (
  call :build 1.0.0 || exit /b 1
  call :build 2.0.0 || exit /b 1
) else (
  call :build "%~1" || exit /b 1
)
echo.
echo Done. Upload a folder from "%~dp0Release".
exit /b 0

:build
set "V=%~1"
echo %V%| findstr /r "^[1-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*$" >nul || (echo Version must look like 3.0.0 & exit /b 1)
set "OUT=Release\%V%"
echo === Building %V%
if exist "%OUT%" rmdir /s /q "%OUT%"
if exist "%OUT%" (echo Cannot replace %OUT%. Close the app and try again. & exit /b 1)
if not exist Release mkdir Release
xcopy /e /i /q /y node_modules\electron\dist "%OUT%" >nul || exit /b 1
ren "%OUT%\electron.exe" HelloWorld.exe || exit /b 1
if exist "%OUT%\resources\default_app.asar" del /q "%OUT%\resources\default_app.asar"
for %%F in ("%OUT%\locales\*.pak") do if /i not "%%~nxF"=="en-US.pak" del /q "%%F"
xcopy /e /i /q /y src "%OUT%\resources\app\src" >nul || exit /b 1
rem Only resources\app differs between versions, so updates are very small.
>"%OUT%\resources\app\package.json" echo {"name":"hello-world-demo","version":"%V%","main":"src/main.js"}
echo === Ready: %OUT%
exit /b 0
