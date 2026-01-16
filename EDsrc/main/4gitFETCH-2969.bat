@ECHO OFF
set "prj=5buttngina"
:: set prj MUST in LINE 2 :: ws edit src prj-name-dir ::
REM *** IMPORTANT: The first 3 lines (including "set prj=...") used by  external software it interacts with.
rem !!!DO NOT CHANGE!!! ***
rem 4 gitFETCH
set "cmdnam=gitFETCH"
set "cmdnum=4"
SETLOCAL
rem  ;1gitPUSH 2barePUSH 3bare-gitPUSH 4BAreFETCH 5gitFETCH 6gitPUSH 7merge-NU-bare-gitFETCH 
REM *** WICHTIG: Ueberschreibt den Workspace komplett mit der NEUESTEN WEB GITHUB-Version! ***
REM *** Es setzt voraus, dass REPO und REMOTE (origin) existieren. ***
rem --- Globale Konfiguration (ReadOnly) ---
rem    set "REPOdrive=C:\"
set "REPOdrive=D:\"
set "REPO_DIR=%REPOdrive%ws\gitGit\source\workspaces\%prj%"
set "BRANCH=main"
set "REMOTE=origin"
set "KEY_PATH=%USERPROFILE%\.ssh\2\id_ed25519"
rem  only for push 
rem   ;newcode; all FOLDERS="" ai studio used top folder if "%FOLDERS%"=="" ( echo FOLDERS is "" empty - running: git add -A + and stage everything including deletions )
rem Change to Repo directory (Muss existieren!)
if not exist "%REPO_DIR%\" (
  echo Fehler: Repository directory "%REPO_DIR%" not found.
  timeout /t 222
  exit /b 1
)
cd /d "%REPO_DIR%"

rem (Optional) Set Git SSH-Command
set "GIT_SSH_COMMAND=ssh -i "%KEY_PATH%" -o IdentitiesOnly=yes"

echo  - -
echo #######################################################
echo START: GITHUB HARD PULL (Workspace Ueberschreiben - LATEST)
echo #######################################################
echo 1. Fetching latest changes from GITHUB REMOTE %REMOTE%...

rem *** 1. FETCH vom externen Remote (holt nur die Commits) ***
git fetch %REMOTE% %BRANCH%
if errorlevel 1 (
    echo Fehler beim Fetch vom REMOTE %REMOTE%.
    timeout /t 222
    exit /b 1
)
echo Fetch vom REMOTE %REMOTE% erfolgreich.

rem *** 2. HARD RESET auf den aktuellsten Stand von origin/main (Ueberschreibt Workspace) ***
echo 2. HARD RESET: Ueberschreibe Workspace mit der NEUESTEN Version (%REMOTE%/%BRANCH%)...
rem Setzt den lokalen Branch auf den Stand des Remote-Tracking-Branches zurueck und verwirft alle Aenderungen.
git reset --hard %REMOTE%/%BRANCH%
if errorlevel 1 (
    echo FATALER FEHLER: Hard Reset vom REMOTE fehlgeschlagen.
    timeout /t 222
    exit /b 1
)



		rem *** NEU Loesche alle untracked Dateien und Ordner war scheiss punkte in echo  ***
	rem 	echo 3 Cleaning untracked files 
	rem 	git clean -fd
	rem 	if errorlevel 1 (
	rem 		echo   Warnung Clean fehlgeschlagen (nicht kritisch)
	rem 	)

		rem *** end NEU Loesche alle untracked Dateien und Ordner ***

        rem  nee rmdir /s /q  %REPO_DIR%
        rem  "C:\path\to\your\folder"
		
		
		rem del *.* 
		rem del /f /q *.* & for /d %%D in (*) do rd /s /q "%%D"
		rem RMDIR /S /Q "C:\path\to\your\folder" && MKDIR "C:\path\to\your\folder"
		
rem   echo - '  line 77 - RMDIR /S /Q "%REPO_DIR%\EDsrc\main\55My" && MKDIR "%REPO_DIR%\EDsrc\main\55My"  2>nul  '
RMDIR /S /Q "%REPO_DIR%\EDsrc\main\55My"  2>nul
timeout /t 1
RMDIR /S /Q "%REPO_DIR%\EDsrc\main\55My" && MKDIR "%REPO_DIR%\EDsrc\main\55My"  2>nul
timeout /t 1				
mkdir  %REPO_DIR%\EDsrc\main\55My   2>nul


echo  - -
echo #######################################################
echo Hard Reset (Ueberschreiben) erfolgreich.
echo Workspace wurde mit neuestem Stand von GITHUB synchronisiert.
echo  - -
:ENDE
timeout /t 222
ENDLOCAL
exit /b 0
