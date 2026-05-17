@echo off
REM Migration script to rename directories from adl to data
REM Execute this batch file to complete the directory renames

echo ========================================
echo Package Migration: adl to data
echo ========================================
echo.

REM Step 1: Rename main source directory
echo Renaming main source directory...
cd /d "C:\Users\HP\workspace\Hack\sivaraj\develop\smartbatch-data-service\src\main\java\com\smartbadge"
if exist "adl" (
    ren adl data
    echo [OK] Main source directory renamed from 'adl' to 'data'
    dir /B
) else (
    echo [ERROR] Main source directory not found
)
echo.

REM Step 2: Rename test source directory
echo Renaming test source directory...
cd /d "C:\Users\HP\workspace\Hack\sivaraj\develop\smartbatch-data-service\src\test\java\com\smartbadge"
if exist "adl" (
    ren adl data
    echo [OK] Test source directory renamed from 'adl' to 'data'
    dir /B
) else (
    echo [ERROR] Test source directory not found
)
echo.

echo ========================================
echo Migration complete!
echo ========================================
