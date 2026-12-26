@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
title ABO AMER STORE - update
echo.
echo ============================================
echo   ABO AMER STORE - تحديث البرنامج
echo ============================================
echo.
set "SRC=%~dp0app.asar"
if not exist "%SRC%" if exist "%USERPROFILE%\Downloads\app.asar" set "SRC=%USERPROFILE%\Downloads\app.asar"
if not exist "%SRC%" (
  echo [X] مش لاقي ملف app.asar.
  echo     حط الملف app.asar في نفس مجلد الملف ده ^(مجلد التنزيلات عادة^) وجرب تاني.
  echo     Not found: app.asar
  echo.
  pause
  exit /b 1
)
echo [1] بقفل البرنامج لو شغال...
taskkill /IM "ABO AMER STORE.exe" /F >nul 2>&1
timeout /t 2 /nobreak >nul
set "FOUND="
for %%D in ("%LOCALAPPDATA%\Programs" "%ProgramFiles%" "%ProgramFiles(x86)%") do (
  if exist "%%~D\ABO AMER STORE\resources\app.asar" if not defined FOUND set "FOUND=%%~D\ABO AMER STORE\resources\app.asar"
)
if not defined FOUND (
  echo.
  echo [X] مش لاقي مجلد البرنامج. مالمستش حاجة خالص.
  echo     دورت في:
  echo       %LOCALAPPDATA%\Programs\ABO AMER STORE\resources
  echo       %ProgramFiles%\ABO AMER STORE\resources
  echo       %ProgramFiles(x86)%\ABO AMER STORE\resources
  echo     Not found. Nothing was changed.
  echo.
  pause
  exit /b 2
)
echo [2] لقيت البرنامج في:
echo     %FOUND%
echo [3] بحفظ نسخة من القديم باسم app.asar.old ...
copy /y "%FOUND%" "%FOUND%.old" >nul
echo [4] بنسخ النسخة الجديدة ...
copy /y "%SRC%" "%FOUND%" >nul
if errorlevel 1 (
  echo.
  echo [X] النسخ فشل. غالبًا صلاحيات. اقفل الرسالة دي، وكليك يمين على الملف واختار
  echo     "Run as administrator" وجرب تاني.
  echo     Copy failed - try Run as administrator.
  echo.
  pause
  exit /b 3
)
echo.
echo ============================================
echo   تم التحديث بنجاح ✓
echo   النسخة القديمة محفوظة جنبه باسم app.asar.old
echo   افتح البرنامج عادي، بياناتك زي ما هي.
echo   Update done.
echo ============================================
echo.
pause
exit /b 0
