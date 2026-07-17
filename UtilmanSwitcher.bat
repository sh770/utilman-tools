@echo off
:: =============================================
:: Utilman Switcher - Smart Drive Detection
:: =============================================

:: הערות בעברית - הסבר על הקוד

:: הפעלת echo off כדי שהפקודות עצמן לא יוצגו
@echo off

echo.
echo =============================================
echo        Utilman Method Automator
echo =============================================
echo.

set "WIN_DRIVE="
set "DRIVE_COUNT=0"
set "DRIVES="

:: סריקה של כל הכוננים האפשריים שיש בהם Windows
echo [i] Scanning for Windows installations...
for %%d in (C D E F G H I J K) do (
    :: בדיקה אם קיים תיקיית Windows + cmd.exe
    if exist "%%d:\Windows\System32\cmd.exe" (
        :: דילוג על סביבת השחזור עצמה (כדי לא לבלבל)
        if not exist "%%d:\Sources\boot.wim" (
            set /a DRIVE_COUNT+=1
            set "DRIVES=!DRIVES! %%d:"
            echo [i] Found Windows on %%d:
        )
    )
)

:: אם לא נמצא אף כונן
if %DRIVE_COUNT%==0 (
    echo [X] No Windows installation found!
    pause
    exit
)

:: אם יש רק כונן אחד - ממשיך אוטומטית
if %DRIVE_COUNT%==1 (
    for %%d in (%DRIVES%) do set "WIN_DRIVE=%%d"
    echo [i] Only one Windows installation found. Using: %WIN_DRIVE%
) else (
    :: אם יש כמה כוננים - מציג תפריט בחירה
    echo.
    echo Found %DRIVE_COUNT% Windows installations:
    set count=0
    for %%d in (%DRIVES%) do (
        set /a count+=1
        echo   !count!. %%d
    )
    echo.
    choice /c 123456789 /n /m "Select drive number: "
    set "choice=%errorlevel%"
    
    set count=0
    for %%d in (%DRIVES%) do (
        set /a count+=1
        if !count! equ %choice% set "WIN_DRIVE=%%d"
    )
)

echo.
echo [i] Using drive: %WIN_DRIVE%
cd /d %WIN_DRIVE%\Windows\System32

echo.
:: בדיקה אם יש גיבוי - אם כן משחזר, אחרת מכין
if exist "utilman.bak" (
    echo [i] utilman.bak found - Restoring original file...
    copy /y utilman.bak utilman.exe >nul
    if errorlevel 1 (
        echo [X] Error during restore!
    ) else (
        echo [V] Restore completed successfully!
        del utilman.bak >nul 2>&1
        echo [i] Backup file deleted.
    )
) else (
    echo [i] Preparing Utilman method...
    if exist "utilman.exe" (
        :: יוצר גיבוי
        copy /y utilman.exe utilman.bak >nul
        :: מחליף ל-cmd.exe
        copy /y cmd.exe utilman.exe >nul
        if errorlevel 1 (
            echo [X] Error during preparation!
        ) else (
            echo [V] Preparation completed successfully!
            echo.
            echo Restart your computer.
            echo At the login screen press Win + U (5 times).
        )
    ) else (
        echo [X] utilman.exe not found!
    )
)

echo.
echo =============================================
echo Done.
pause
