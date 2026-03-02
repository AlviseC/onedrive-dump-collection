@echo off
:: =================================================================
:: BSOD LOG COLLECTOR - ANGOLO DI WINDOWS
:: Raccolta file .DMP e sincronizzazione su OneDrive
:: =================================================================

:: --- INIZIO BLOCCO AUTO-ELEVAZIONE ---
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
if '%errorlevel%' NEQ '0' (
    echo Richiesta privilegi di amministratore in corso...
    goto uacPrompt
) else ( goto gotAdmin )

:uacPrompt
    echo Set UAC = CreateObject^("Shell.Application"^) > "%temp%\getadmin.vbs"
    echo UAC.ShellExecute "%~s0", "", "", "runas", 1 >> "%temp%\getadmin.vbs"
    "%temp%\getadmin.vbs"
    exit /B

:gotAdmin
    if exist "%temp%\getadmin.vbs" ( del "%temp%\getadmin.vbs" )
    pushd "%cd%"
    CD /D "%~dp0"
:: --- FINE BLOCCO AUTO-ELEVAZIONE ---

title BSOD Collector - Angolo di Windows
color 09

echo ===================================================
echo   RACCOLTA LOG SCHERMATA BLU (BSOD)
echo ===================================================
echo.
echo Questo script cerchera i file Minidump creati durante
echo i crash di sistema e li copiera nel tuo OneDrive.
echo.
pause

:: --- 1. IDENTIFICAZIONE CARTELLA ONEDRIVE ---
:: OneDrive memorizza il suo percorso in una variabile d'ambiente
if "%OneDrive%"=="" (
    echo [ERRORE] Cartella OneDrive non trovata. 
    echo Assicurati che l'app OneDrive sia configurata.
    pause
    exit
)

set "targetDir=%OneDrive%\BSOD_Logs_%COMPUTERNAME%"

:: --- 2. CREAZIONE CARTELLA DI DESTINAZIONE ---
if not exist "%targetDir%" (
    mkdir "%targetDir%"
)

echo [1/2] Analisi cartella Minidump...

:: --- 3. COPIA DEI FILE DUMP ---
:: Usiamo xcopy per copiare solo i file .dmp esistenti
if exist "%SystemRoot%\Minidump\*.dmp" (
    xcopy "%SystemRoot%\Minidump\*.dmp" "%targetDir%\" /Y /I
    echo Copia dei file Minidump completata.
) else (
    echo Nessun file Minidump trovato in %SystemRoot%\Minidump.
)

:: Controlliamo anche il dump completo (MEMORY.DMP) - Attenzione: puo essere molto grande!
if exist "%SystemRoot%\MEMORY.DMP" (
    echo [ATTENZIONE] Trovato file MEMORY.DMP (molto grande).
    echo Vuoi copiare anche questo nel Cloud? [S/N]
    choice /c SN /m "Scelta:"
    if errorlevel 1 if not errorlevel 2 (
        echo Copia in corso... (potrebbe richiedere tempo)
        xcopy "%SystemRoot%\MEMORY.DMP" "%targetDir%\" /Y
    )
)

:: --- 4. FINE ---
echo.
echo ===================================================
echo   OPERAZIONE COMPLETATA
echo ===================================================
echo I file sono stati copiati in:
echo %targetDir%
echo.
echo Se OneDrive e attivo, iniziera ora il caricamento.
echo Invia il link della cartella al supporto tecnico.
echo.
pause
exit