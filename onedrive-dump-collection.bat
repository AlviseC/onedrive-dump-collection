@echo off
:: =================================================================
:: BSOD LOG COLLECTOR V2.1 - ANGOLO DI WINDOWS
:: Versione con elevazione stabile e gestione errori "No-DMP"
:: =================================================================

:: --- INIZIO BLOCCO ELEVAZIONE STABILE ---
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
if '%errorlevel%' NEQ '0' (
    echo Richiesta privilegi di amministratore...
    goto uacPrompt
) else ( goto gotAdmin )

:uacPrompt
    echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
    echo UAC.ShellExecute "cmd.exe", "/c ""%~f0"" ", "", "runas", 1 >> "%temp%\getadmin.vbs"
    "%temp%\getadmin.vbs"
    exit /B

:gotAdmin
    if exist "%temp%\getadmin.vbs" ( del "%temp%\getadmin.vbs" )
    cd /d "%~dp0"
:: --- FINE BLOCCO ELEVAZIONE ---

title BSOD Collector - Angolo di Windows
color 09

echo ===================================================
echo   RACCOLTA LOG SCHERMATA BLU (BSOD)
echo ===================================================
echo.

:: --- 1. CONTROLLO PREVENTIVO ESISTENZA FILE ---
:: Se non ci sono nè Minidump nè MEMORY.DMP, avvisiamo subito e fermiamo tutto
set "foundAny=0"
if exist "%SystemRoot%\Minidump\*.dmp" set "foundAny=1"
if exist "%SystemRoot%\MEMORY.DMP" set "foundAny=1"

if "%foundAny%"=="0" (
    color 0c
    echo [!] ERRORE: Non e stato trovato alcun file di log BSOD.
    echo Il sistema non ha generato dump o sono stati puliti.
    echo.
    echo Percorso analizzato: %SystemRoot%\Minidump
    echo.
    echo Premi un tasto per uscire...
    pause >nul
    exit
)

:: --- 2. LOGICA DI RILEVAMENTO DESTINAZIONE ---
if defined OneDrive (
    if exist "%OneDrive%" (
        set "targetDir=%OneDrive%\BSOD_Logs_%COMPUTERNAME%"
        echo [OK] Destinazione: OneDrive Cloud.
    ) else (
        goto :noOneDrive
    )
) else (
    :noOneDrive
    echo [!] OneDrive non trovato. Destinazione: DESKTOP.
    set "targetDir=%USERPROFILE%\Desktop\BSOD_Logs_%COMPUTERNAME%"
)

if not exist "%targetDir%" mkdir "%targetDir%"

:: --- 3. COPIA DEI FILE ---
echo.
echo [1/2] Copia file Minidump...
if exist "%SystemRoot%\Minidump\*.dmp" (
    xcopy "%SystemRoot%\Minidump\*.dmp" "%targetDir%\" /Y /I /Q
    echo [OK] Minidump copiati con successo.
) else (
    echo [-] Nessun Minidump trovato, proseguo...
)

if exist "%SystemRoot%\MEMORY.DMP" (
    echo.
    echo [!] Trovato MEMORY.DMP (Full Dump).
    choice /c SN /m "Vuoi copiare anche questo file voluminoso?"
    if errorlevel 1 if not errorlevel 2 (
        echo Copia in corso... attendere...
        xcopy "%SystemRoot%\MEMORY.DMP" "%targetDir%\" /Y /Q
        echo [OK] Full Dump copiato.
    )
)

:: --- 4. REPORT SISTEMA ---
echo.
echo [2/2] Generazione report PC_Info.txt...
(
    echo INFO SISTEMA - %COMPUTERNAME%
    echo Data: %date% %time%
    echo -----------------------------------
    systeminfo | findstr /B /C:"OS Name" /C:"OS Version" /C:"System Type"
) > "%targetDir%\PC_Info.txt"

echo.
echo ===================================================
echo   OPERAZIONE COMPLETATA!
echo ===================================================
echo I file sono pronti in: 
echo %targetDir%
echo.
echo Premi un tasto per chiudere questa finestra.
pause >nul
exit
