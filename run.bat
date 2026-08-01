@echo off
setlocal

title Tu_dong_tai_165

::===============================
:: Thu muc luu
::===============================
set DOWNLOAD=%USERPROFILE%\Downloads\AutoInstaller

if not exist "%DOWNLOAD%" mkdir "%DOWNLOAD%"

echo.
echo ===============================
echo Downloading files...
echo ===============================
echo.

:: Google Drive
echo [1/5] Downloading package.zip...
curl -L --retry 3 -o "%DOWNLOAD%\Office" ^
"https://raw.githubusercontent.com/thien123cps/cai_dat/main/OfficeSetup.exe"

:: Zalo
echo [2/5] Downloading Zalo...
curl -L --retry 3 -o "%DOWNLOAD%\ZaloSetup.exe" ^
"https://res-download-pc-te-vnso-pt-39.zadn.vn/win/ZaloSetup-26.7.10.exe"

:: UniKey
echo [3/5] Downloading UniKey...
curl -L --retry 3 -o "%DOWNLOAD%\UniKey.zip" ^
"https://www.unikey.org/assets/release/unikey46RC2-230919-win64.zip"

:: UltraViewer
echo [4/5] Downloading UltraViewer...
curl -L --retry 3 -o "%DOWNLOAD%\UltraViewer.exe" ^
"https://dl2.ultraviewer.net/UltraViewer_setup_6.6.133_vi.exe"

:: Google Chrome
echo [5/5] Downloading Google Chrome...
curl -L --retry 3 -o "%DOWNLOAD%\ChromeSetup.exe" ^
"https://dl.google.com/chrome/install/latest/chrome_installer.exe"

echo.
echo ===============================
echo Download complete.
echo Files saved to:
echo %DOWNLOAD%
echo ===============================

pause