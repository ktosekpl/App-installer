@echo off
chcp 65001 >nul
:: =================================================================
:: BLOKADA: Sprawdzanie uprawnień administratora
:: =================================================================
net session >nul 2>&1
if %errorLevel% neq 0 (
    title BŁĄD: Brak uprawnień Administratora!
    color 0C
    echo =================================================================
    echo   BŁĄD: Ten skrypt WYMAGA uprawnień administratora!
    echo =================================================================
    echo(
    echo   Aby instalator mógł działać poprawnie:
    echo   1. Zamknij to okno.
    echo   2. Kliknij na plik .bat prawym przyciskiem myszy.
    echo   3. Wybierz opcję: "Uruchom jako administrator".
    echo(
    echo =================================================================
    pause
    exit /b
)

winget --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Inicjalizacja WinGet, czekaj chwilę...
    powershell -NoProfile -Command "Add-AppxPackage -RegisterByFamilyName -MainPackage Microsoft.DesktopAppInstaller_8wekyb3d8bbwe" >nul 2>&1
    timeout /t 3 /nobreak >nul
)
winget source update --disable-interactivity >nul 2>&1

title Menu Ktośko-Instalatora Aplikacji
:MENU
cls
color 07
echo =================================================================
echo   Wybierz pakiet programów do zainstalowania (Wpisz numer):
echo =================================================================
echo   1 - Pakiet Systemowy (PowerToys, WinToys, Sysinternals)
echo   2 - Pakiet Wydajnościowy (Fan Control, Afterburner, Thread Pilot, Process Lasso)
echo   3 - Pakiet dla Twórców (OBS, Kdenlive, Blockbench)
echo   4 - Pakiet dla Graczy i Narzędzia (Steam, Discord, Revo, VPN, SDIO na Pulpit, DirectX, C++)
echo   5 - Pakiet Wyglądu i Kastomizacji (WinDynamic, Windhawk, Lively, Seelen UI)
echo   6 - Uruchom Chris Titus Tech Windows Utility (PowerShell)
echo   7 - Wyjście
echo =================================================================
set "wybor="
set /p "wybor=Twój wybór: "

if "%wybor%"=="1" goto SYSTEMOWE
if "%wybor%"=="2" goto WYDAJNOSC
if "%wybor%"=="3" goto TWORCY
if "%wybor%"=="4" goto GRACZE
if "%wybor%"=="5" goto WYGLAD
if "%wybor%"=="6" goto TITUS
if "%wybor%"=="7" exit /b
goto MENU

:SYSTEMOWE
cls
echo [1/3] Instalowanie Microsoft PowerToys...
winget install --exact --id Microsoft.PowerToys --silent --accept-source-agreements --accept-package-agreements
echo [2/3] Instalowanie WinToys...
winget install --exact --id 9P8LTPGCBZXD --source msstore --silent --accept-source-agreements --accept-package-agreements
echo [3/3] Instalowanie Microsoft Sysinternals...
winget install --exact --id 9P7KNL5RWT25 --source msstore --silent --accept-source-agreements --accept-package-agreements
echo =================================================================
echo   Pakiet Systemowy został zainstalowany!
echo =================================================================
pause
goto MENU

:WYDAJNOSC
cls
echo [1/4] Instalowanie Fan Control (Sterowanie wentylatorami)...
winget install --exact --id Rem0o.FanControl --silent --accept-source-agreements --accept-package-agreements
echo [2/4] Instalowanie MSI Afterburner...
winget install --exact --id Guru3D.Afterburner --silent --accept-source-agreements --accept-package-agreements
echo [3/4] Instalowanie Thread Pilot (Optymalizacja wątków CPU)...
winget install --exact --id PrimeBuild.ThreadPilot --silent --accept-source-agreements --accept-package-agreements
echo [4/4] Instalowanie Process Lasso (Stabilizacja klatek i CPU)...
winget install --exact --id BitSum.ProcessLasso --silent --accept-source-agreements --accept-package-agreements
echo =================================================================
echo   Pakiet Wydajnościowy został zainstalowany!
echo =================================================================
pause
goto MENU

:TWORCY
cls
echo [1/3] Instalowanie OBS Studio...
winget install --exact --id OBSProject.OBSStudio --silent --accept-source-agreements --accept-package-agreements

echo [2/3] Instalowanie Kdenlive (Edytor wideo)...
winget install --exact --id KDE.Kdenlive --silent --accept-source-agreements --accept-package-agreements

echo [3/3] Instalowanie Blockbench (Modele 3D)...
winget install --exact --id JannisX11.Blockbench --silent --accept-source-agreements --accept-package-agreements

echo =================================================================
echo   Pakiet dla Twórców został zainstalowany!
echo =================================================================
pause
goto MENU

:GRACZE
cls
echo [1/8] Instalowanie Steam...
winget install --exact --id Valve.Steam --silent --accept-source-agreements --accept-package-agreements
echo [2/8] Instalowanie Revo Uninstaller...
winget install --exact --id RevoUninstaller.RevoUninstaller --silent --accept-source-agreements --accept-package-agreements
echo [3/8] Instalowanie Hide.me VPN...
winget install --exact --id eVenture.HideMe --silent --accept-source-agreements --accept-package-agreements
echo [4/8] Instalowanie Proton VPN...
winget install --exact --id Proton.ProtonVPN --silent --accept-source-agreements --accept-package-agreements
echo [5/8] Instalowanie Discord...
winget install --exact --id Discord.Discord --silent --accept-source-agreements --accept-package-agreements
echo [6/8] Instalowanie bibliotek Visual C++ (Wymagane do gier)...
winget install --exact --id abbodi1406.vcredist --silent --accept-source-agreements --accept-package-agreements
echo [7/8] Instalowanie bibliotek DirectX (Wymagane do klasycznych gier)...
winget install --exact --id Microsoft.DirectX --silent --accept-source-agreements --accept-package-agreements
echo [8/8] Instalowanie Snappy Driver Installer Origin (SDIO)...
winget install --exact --id GlennDelahoy.SnappyDriverInstallerOrigin --scope machine --silent --accept-source-agreements --accept-package-agreements
if %errorlevel% neq 0 winget install --exact --id GlennDelahoy.SnappyDriverInstallerOrigin --silent --accept-source-agreements --accept-package-agreements

echo Inicjalizacja pakietu SDIO (Czekaj, to może chwilkę potrwać)...
timeout /t 5 /nobreak >nul

echo Tworzenie inteligentnego skrótu do SDIO na Pulpicie...
powershell -NoProfile -Command "$ws = New-Object -ComObject WScript.Shell; $roots = @((Join-Path $env:ProgramFiles 'WinGet\Packages'), (Join-Path $env:LOCALAPPDATA 'Microsoft\WinGet\Packages')) | Where-Object { Test-Path $_ }; $target = $null; if ($roots) { for ($i = 0; $i -lt 10 -and -not $target; $i++) { $target = (Get-ChildItem -Path @($roots) -Filter 'SDIO_auto.bat' -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1).FullName; if (-not $target) { Start-Sleep -Seconds 2 } } }; if ($target) { $s = $ws.CreateShortcut((Join-Path ([Environment]::GetFolderPath('Desktop')) 'SDIO.lnk')); $s.TargetPath = $target; $s.WorkingDirectory = Split-Path $target; $s.Save(); Write-Output 'Skrót utworzony pomyślnie!' } else { Write-Output 'Nie znaleziono pliku SDIO_auto.bat.' }"

echo =================================================================
echo   Pakiet dla Graczy został zainstalowany!
echo =================================================================
pause
goto MENU

:WYGLAD
cls
echo [1/4] Instalowanie WinDynamicDesktop (Dynamiczne tapety dzień/noc)...
winget install --exact --id t1m0thyj.WinDynamicDesktop --silent --accept-source-agreements --accept-package-agreements
echo [2/4] Instalowanie Windhawk (Zaawansowane modyfikacje systemu)...
winget install --exact --id RamenSoftware.Windhawk --silent --accept-source-agreements --accept-package-agreements
echo [3/4] Instalowanie Lively Wallpaper (Ruchome tapety wideo)...
winget install --exact --id rocksdanister.LivelyWallpaper --silent --accept-source-agreements --accept-package-agreements
echo [4/4] Instalowanie Seelen UI (Całkowita zmiana wyglądu pulpitu)...
winget install --exact --id Seelen.SeelenUI --silent --accept-source-agreements --accept-package-agreements
echo =================================================================
echo   Pobieranie pakietu wyglądu zakończone!
echo =================================================================
pause
goto MENU

:TITUS
cls
echo Uruchamianie oficjalnego narzędzia Chris Titus Tech Utility...
echo Za chwilę otworzy się nowe okno konsoli PowerShell.
powershell -NoProfile -Command "Start-Process powershell -ArgumentList '-ExecutionPolicy Bypass', '-Command', 'irm https://christitus.com/win | iex' -Verb RunAs"
pause
goto MENU
