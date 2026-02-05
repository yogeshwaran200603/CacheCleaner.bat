@echo off
title Windows Cache Cleaner - Complete System Optimizer
color 0A
mode con: cols=80 lines=30

:: Check for administrator privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo.
    echo [ERROR] This script requires Administrator privileges!
    echo.
    echo Please right-click and select "Run as administrator"
    echo.
    pause
    exit /b 1
)

:MAIN_MENU
cls
echo ========================================
echo      WINDOWS CACHE CLEANER v2.0
echo ========================================
echo.
echo      [1] Quick Clean (Recommended)
echo      [2] Deep Clean (All Caches)
echo      [3] Browser Cache Only
echo      [4] Windows Update Cache
echo      [5] DNS Cache Flush
echo      [6] System Temp Files
echo      [7] View Disk Space
echo      [8] Exit
echo.
echo ========================================
echo.
set /p choice="Select option [1-8]: "

if "%choice%"=="1" goto QUICK_CLEAN
if "%choice%"=="2" goto DEEP_CLEAN
if "%choice%"=="3" goto BROWSER_CACHE
if "%choice%"=="4" goto WINDOWS_UPDATE
if "%choice%"=="5" goto DNS_FLUSH
if "%choice%"=="6" goto SYSTEM_TEMP
if "%choice%"=="7" goto DISK_SPACE
if "%choice%"=="8" goto EXIT
goto INVALID_CHOICE

:QUICK_CLEAN
cls
echo ========================================
echo          QUICK CLEAN - RUNNING
echo ========================================
echo.
echo Cleaning temporary files...
del /q /f /s "%temp%\*" >nul 2>&1
rd /s /q "%temp%" >nul 2>&1
md "%temp%" >nul 2>&1

echo Cleaning Windows Temp folder...
del /q /f /s "C:\Windows\Temp\*" >nul 2>&1

echo Cleaning Prefetch files...
del /q /f /s "C:\Windows\Prefetch\*" >nul 2>&1

echo Clearing Recycle Bin...
powershell -Command "Clear-RecycleBin -Force"

echo Flushing DNS cache...
ipconfig /flushdns >nul

echo.
echo ========================================
echo      QUICK CLEAN COMPLETED!
echo ========================================
echo.
echo Temporary files, cache, and DNS cleared.
echo.
pause
goto MAIN_MENU

:DEEP_CLEAN
cls
echo ========================================
echo          DEEP CLEAN - RUNNING
echo ========================================
echo.
echo WARNING: This will clear ALL cache files
echo         and may take several minutes.
echo.
set /p confirm="Continue? (Y/N): "
if /i not "%confirm%"=="Y" goto MAIN_MENU

echo.
echo [1/8] Clearing all temporary files...
del /q /f /s "%tmp%\*" >nul 2>&1
del /q /f /s "%temp%\*" >nul 2>&1
rd /s /q "%temp%" >nul 2>&1
md "%temp%" >nul 2>&1

echo [2/8] Cleaning Windows system temp...
del /q /f /s "C:\Windows\Temp\*" >nul 2>&1
del /q /f /s "C:\Windows\Logs\*" >nul 2>&1

echo [3/8] Clearing Prefetch data...
del /q /f /s "C:\Windows\Prefetch\*" >nul 2>&1

echo [4/8] Cleaning user temp files...
del /q /f /s "%userprofile%\AppData\Local\Temp\*" >nul 2>&1
del /q /f /s "%userprofile%\AppData\Local\Microsoft\Windows\INetCache\*" >nul 2>&1
del /q /f /s "%userprofile%\AppData\Local\Microsoft\Windows\History\*" >nul 2>&1

echo [5/8] Clearing browser caches...
call :CLEAN_CHROME
call :CLEAN_FIREFOX
call :CLEAN_EDGE

echo [6/8] Cleaning Windows Update cache...
net stop wuauserv >nul 2>&1
rd /s /q "C:\Windows\SoftwareDistribution" >nul 2>&1
md "C:\Windows\SoftwareDistribution" >nul 2>&1
net start wuauserv >nul 2>&1

echo [7/8] Flushing system caches...
ipconfig /flushdns >nul
arp -d * >nul 2>&1
netsh winsock reset >nul 2>&1

echo [8/8] Emptying Recycle Bin...
powershell -Command "Clear-RecycleBin -Force"

echo.
echo ========================================
echo      DEEP CLEAN COMPLETED!
echo ========================================
echo.
echo All system caches have been cleared.
echo Recommended to restart your computer.
echo.
pause
goto MAIN_MENU

:BROWSER_CACHE
cls
echo ========================================
echo        BROWSER CACHE CLEANER
echo ========================================
echo.
echo [1] Chrome Cache
echo [2] Firefox Cache
echo [3] Edge Cache
echo [4] All Browsers
echo [5] Back to Menu
echo.
set /p browser="Select browser [1-5]: "

if "%browser%"=="1" (
    call :CLEAN_CHROME
    goto BROWSER_DONE
)
if "%browser%"=="2" (
    call :CLEAN_FIREFOX
    goto BROWSER_DONE
)
if "%browser%"=="3" (
    call :CLEAN_EDGE
    goto BROWSER_DONE
)
if "%browser%"=="4" (
    call :CLEAN_CHROME
    call :CLEAN_FIREFOX
    call :CLEAN_EDGE
    goto BROWSER_DONE
)
if "%browser%"=="5" goto MAIN_MENU
goto BROWSER_CACHE

:BROWSER_DONE
echo.
echo Browser cache cleaning completed!
echo.
pause
goto MAIN_MENU

:CLEAN_CHROME
echo   Cleaning Chrome cache...
del /q /f /s "%LocalAppData%\Google\Chrome\User Data\Default\Cache\*" >nul 2>&1
del /q /f /s "%LocalAppData%\Google\Chrome\User Data\Default\Cookies" >nul 2>&1
del /q /f /s "%LocalAppData%\Google\Chrome\User Data\Default\History" >nul 2>&1
del /q /f /s "%LocalAppData%\Google\Chrome\User Data\Default\Local Storage\*" >nul 2>&1
exit /b

:CLEAN_FIREFOX
echo   Cleaning Firefox cache...
del /q /f /s "%AppData%\Mozilla\Firefox\Profiles\*\cache2\entries\*" >nul 2>&1
del /q /f /s "%AppData%\Mozilla\Firefox\Profiles\*\cookies.sqlite" >nul 2>&1
del /q /f /s "%AppData%\Mozilla\Firefox\Profiles\*\places.sqlite" >nul 2>&1
exit /b

:CLEAN_EDGE
echo   Cleaning Microsoft Edge cache...
del /q /f /s "%LocalAppData%\Microsoft\Edge\User Data\Default\Cache\*" >nul 2>&1
del /q /f /s "%LocalAppData%\Microsoft\Edge\User Data\Default\Cookies" >nul 2>&1
del /q /f /s "%LocalAppData%\Microsoft\Edge\User Data\Default\History" >nul 2>&1
exit /b

:WINDOWS_UPDATE
cls
echo ========================================
echo     WINDOWS UPDATE CACHE CLEANER
echo ========================================
echo.
echo WARNING: This will stop Windows Update service
echo.
set /p confirm="Continue? (Y/N): "
if /i not "%confirm%"=="Y" goto MAIN_MENU

echo.
echo Stopping Windows Update service...
net stop wuauserv >nul 2>&1
net stop cryptSvc >nul 2>&1
net stop bits >nul 2>&1
net stop msiserver >nul 2>&1

echo Cleaning update cache...
rd /s /q "C:\Windows\SoftwareDistribution" >nul 2>&1
md "C:\Windows\SoftwareDistribution" >nul 2>&1

echo Restarting services...
net start wuauserv >nul 2>&1
net start cryptSvc >nul 2>&1
net start bits >nul 2>&1
net start msiserver >nul 2>&1

echo Flushing DNS...
ipconfig /flushdns >nul

echo.
echo ========================================
echo Windows Update cache cleared successfully!
echo ========================================
echo.
echo Run Windows Update to download fresh files.
echo.
pause
goto MAIN_MENU

:DNS_FLUSH
cls
echo ========================================
echo          DNS CACHE FLUSH
echo ========================================
echo.
echo Flushing DNS resolver cache...
ipconfig /flushdns
echo.

echo Resetting NetBIOS cache...
nbtstat -R
echo.

echo Clearing ARP cache...
arp -d *
echo.

echo Resetting Winsock catalog...
netsh winsock reset
echo.

echo ========================================
echo      DNS & NETWORK CACHE CLEARED!
echo ========================================
echo.
pause
goto MAIN_MENU

:SYSTEM_TEMP
cls
echo ========================================
echo       SYSTEM TEMP FILES CLEANER
echo ========================================
echo.
echo [1] Windows Temp Files
echo [2] User Temp Files
echo [3] Event Logs
echo [4] Error Reports
echo [5] All System Temp
echo.
set /p tempchoice="Select [1-5]: "

if "%tempchoice%"=="1" goto WINDOWS_TEMP
if "%tempchoice%"=="2" goto USER_TEMP
if "%tempchoice%"=="3" goto EVENT_LOGS
if "%tempchoice%"=="4" goto ERROR_REPORTS
if "%tempchoice%"=="5" goto ALL_SYSTEM_TEMP
goto SYSTEM_TEMP

:WINDOWS_TEMP
echo Cleaning Windows Temp...
del /q /f /s "C:\Windows\Temp\*" >nul 2>&1
del /q /f /s "C:\Windows\Logs\*" >nul 2>&1
goto TEMP_DONE

:USER_TEMP
echo Cleaning User Temp...
del /q /f /s "%userprofile%\AppData\Local\Temp\*" >nul 2>&1
del /q /f /s "%tmp%\*" >nul 2>&1
goto TEMP_DONE

:EVENT_LOGS
echo Clearing Event Logs...
wevtutil el | foreach {wevtutil cl "$_"} >nul 2>&1
goto TEMP_DONE

:ERROR_REPORTS
echo Cleaning Error Reports...
del /q /f /s "%WinDir%\System32\config\systemprofile\AppData\Local\CrashDumps\*" >nul 2>&1
del /q /f /s "%LOCALAPPDATA%\Microsoft\Windows\WER\*" >nul 2>&1
goto TEMP_DONE

:ALL_SYSTEM_TEMP
echo Cleaning all system temp files...
call :WINDOWS_TEMP
call :USER_TEMP
call :EVENT_LOGS
call :ERROR_REPORTS

:TEMP_DONE
echo.
echo System temp files cleaned successfully!
echo.
pause
goto MAIN_MENU

:DISK_SPACE
cls
echo ========================================
echo          DISK SPACE ANALYZER
echo ========================================
echo.
echo Analyzing disk space usage...
echo.
echo Drive Information:
echo ------------------
fsutil fsinfo drives | find /v "" | find /v "Drives"
echo.
echo Free Space by Drive:
echo --------------------
for %%d in (C D E F G H I J K L M N O P Q R S T U V W X Y Z) do (
    if exist %%d:\ (
        fsutil volume diskfree %%d: | find "of free" >nul && (
            for /f "tokens=3,6,7 delims=:() " %%a in ('fsutil volume diskfree %%d: ^| find "of free"') do (
                echo Drive %%d: %%a free (%%b/%%c)
            )
        )
    )
)
echo.
echo Large Folders (Top 10):
echo -----------------------
powershell -Command "Get-ChildItem -Path C:\ -Directory -ErrorAction SilentlyContinue | Select-Object -First 10 | ForEach-Object { $size = (Get-ChildItem -Path $_.FullName -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum / 1GB; Write-Host ('{0}: {1:N2} GB' -f $_.Name, $size) }"
echo.
pause
goto MAIN_MENU

:INVALID_CHOICE
echo.
echo Invalid choice! Please enter a number between 1-8.
timeout /t 2 >nul
goto MAIN_MENU

:EXIT
cls
echo ========================================
echo        THANK YOU FOR USING
echo        WINDOWS CACHE CLEANER
echo ========================================
echo.
echo Closing in 3 seconds...
timeout /t 3 >nul
exit