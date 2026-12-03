@echo off
REM Open BO3 Power BI Project correctly
REM This script opens the project folder with Power BI Desktop

cd /d "C:\Users\lain\Desktop\ESPRIT-AI\PY-DATA\MLB\POWER-BI\BO3_pbip"

REM Find Power BI Desktop and open the current folder as a project
for /f "tokens=*" %%i in ('where.exe PBIDesktop.exe 2^>nul') do set "PBIPATH=%%i"

if defined PBIPATH (
    start "" "!PBIPATH!" -o "%cd%"
) else (
    REM Try the default installation path
    if exist "C:\Program Files\Microsoft Power BI Desktop\bin\PBIDesktop.exe" (
        start "" "C:\Program Files\Microsoft Power BI Desktop\bin\PBIDesktop.exe" -o "%cd%"
    ) else (
        echo Error: Power BI Desktop not found!
        pause
    )
)
