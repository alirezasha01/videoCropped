@echo off
chcp 65001 >nul
title Video Cropper - 888x512
echo ===============================
echo   Video Cropper - 888x512
echo   Center Crop
echo ===============================
echo.

:: بررسی FFmpeg
ffmpeg -version >nul 2>&1
if errorlevel 1 (
    echo ERROR: FFmpeg not found!
    pause
    exit /b
)

if not exist "Cropped_Videos" mkdir "Cropped_Videos"

setlocal enabledelayedexpansion
set /a count=0
set /a success=0

echo Starting crop process...
echo.

for %%i in (*.mp4 *.avi *.mov *.mkv *.gif) do (
    set /a count+=1
    echo [!count!] Processing: %%~ni
    
    :: کراپ ساده به اندازه 888x512 از مرکز
    ffmpeg -i "%%i" -vf "crop=888:512:(iw-888)/2:(ih-512)/2" -c:a copy "Cropped_Videos\%%~ni.mp4" -y
    
    if exist "Cropped_Videos\%%~ni.mp4" (
        set /a success+=1
        echo   ✅ Success: %%~ni.mp4
    ) else (
        echo   ❌ Failed: %%~ni
    )
)

echo.
echo ===============================
echo COMPLETED: !success! / !count! files
echo Output: Cropped_Videos folder
echo ===============================
pause