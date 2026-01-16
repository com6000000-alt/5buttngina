@ECHO OFF
set "prj=5buttngina"
:: set prj MUST in LINE 2 :: ws edit src prj-name-dir ::
REM *** IMPORTANT: The first 3 lines (including "set prj=...") used by  external software it interacts with.
rem !!!DO NOT CHANGE!!! ***
rem 2 bare-gitPUSH
set "cmdnam=bare-gitPUSH"
set "cmdnum=2"
SETLOCAL
rem  ;1gitPUSH 2barePUSH 3bare-gitPUSH 4BAreFETCH 5gitFETCH 6gitPUSH 7merge-NU-bare-gitFETCH 
rem  dummy 0barePUSH 1  8  9  10  12 
REM *** only push . must exist: REPO, BARE-REPO und REMOTE  ***
rem --- Globale Konfiguration (ReadOnly) ---
rem    set "REPOdrive=C:\"
set "REPOdrive=D:\"
set "REPO_DIR=%REPOdrive%ws\gitGit\source\workspaces\%prj%"
set "BARE_DIR=%REPOdrive%ws\gitGit\source\local-bare-repos\%prj%.git"
set "BRANCH=main"
set "REMOTE=origin"
rem  only for push
rem   ;newcode; all FOLDERS="" ai studio used top folder if "%FOLDERS%"=="" ( echo FOLDERS is "" empty - running: git add -A + and stage everything including deletions )
rem   set FOLDERS= (without quotation marks or a value) - this removes it from the environment.
rem  set "FOLDERS=" 
set "FOLDERS=EDsrc  EDsrc/main EDsrc/main/55My EDsrc\\.. EDsrc\.."
set "KEY_PATH=%USERPROFILE%\.ssh\2\id_ed25519"

REM Die vollstaendige URL wird nur zur Anzeige benoetigt, falls die Remote-Logik wieder aktiv wird.
rem  down   set "GITHUB_USER_URL=https://github.com/com6000000-alt
rem  down   set "FULL_REMOTE_URL=%GITHUB_USER_URL%/%prj%"

rem  rem  new auth code gemini giGit wiki
rem  ver1 del? --------------------------------------------------------------------------------
rem   ver4 1 
rem direct run=
rem            py -m aider --model gemini/gemini-1.5-pro  
rem   ver 1 and 2 deleted------------------------------------------------------------------------------
@ECHO OFF
REM CONFIG
set "KEY_PATH=%USERPROFILE%\.ssh\2\id_ed25519"
set "GITHUB_USER_URL=https://github.com/com6000000-alt
set "FULL_REMOTE_URL=%GITHUB_USER_URL%/%prj%"

REM 1 GITHUB CLI CHECK
gh auth status >nul 2>&1
if %ERRORLEVEL% NEQ 0 echo WARNING AI Auth gh cli not active

REM 2 GOOGLE API KEY CHECK
if "%GOOGLE_API_KEY%"=="" goto NO_KEY
goto START_AIDER

:NO_KEY
echo ERROR GOOGLE_API_KEY missing
echo USE setx GOOGLE_API_KEY your_key
pause
goto GIT_CLEANUP

:START_AIDER
REM 3 AIDER EXECUTION
REM Startet die KI-Sitzung. Batch pausiert bis Aider schließt.
py -m aider --model gemini/gemini-1.5-pro --exit-short-format

:GIT_CLEANUP
REM 4 GIT NORMALIZATION
git config --global init.defaultBranch main 2>nul
git branch -m master main 2>nul

echo Ready for Push
rem  end ver4  ver 1 and 2 deleted------------------------------------------------------------------------------
REM

rem *** ENTFERNT: mkdir %REPO_DIR% und %BARE_DIR% ***
git config --global init.defaultBranch main   2>nul
git branch -m master main    2>nul

REM Check if a custom commit message was passed
if "%COMMIT_MSG%"=="" (
    set "COMMIT_MSG=Auto-Commit %DATE% %TIME% see comments in file OLDCODE: NEWCODE: "
)

rem -------------------------------------------------------
rem 1) TAG GENERATION WITH PSEUDO-VERSIONING (Code Block)
rem -------------------------------------------------------
set "YY=%DATE:~2,2%"
set "MON=%DATE:~5,2%"
set "DAY=%DATE:~8,2%"
set "H=%TIME:~0,2%"
if "%H:~0,1%"==" " set "H=0%H:~1,1%"
set "MIN=%TIME:~3,2%"
set "SEC=%TIME:~6,2%"
set /a BASEYY=24
set /a yearssince = YY - BASEYY
if %yearssince% Lss 0 set /a yearssince=0
set /a SEC_DAY=24*3600
set /a SEC_MONTH=30*SEC_DAY
set /a SEC_YEAR=360*SEC_DAY
set /a mon = 1%MON% - 1
set /a day = 1%DAY% - 1
set /a hour = 1%H% - 1
set /a minute = 1%MIN% - 1
set /a second = 1%SEC% - 1
set /a total = yearssince*SEC_YEAR + mon*SEC_MONTH + day*SEC_DAY + hour*3600 + minute*60 + second
set /a step = (total / 50) %% 1000000000
set /a step = step   -6521726
rem add /50 because it is ok no need tooo big numbers qq66yy
set /a step = step + 1000000
echo ver NR.   %step%
set "num=000000000%step%"
set "num=%num:~-9%"
rem "version=datim_ 890
set "version=bagitputim_%num:~0,3%.%num:~3,3%.%num:~6,3%"
echo version: %version%
set "TAG_NAME=%version%"
echo Generated Tag Name: %TAG_NAME%
set "TAG_MSG_USER=[2033]"
echo.
set /p TAG_MSG_USER="Enter a Tag Message (Default: Release %TAG_NAME%): "
if "%TAG_MSG_USER%"=="" (
    set "TAG_MSG_USER=Release %TAG_NAME%"
)
echo _ _
echo  _ prj: %prj%    _ branch: %branch%
echo  _ TAG_MSG_USER: %TAG_MSG_USER%   _ TAG_NAME: %TAG_NAME%
echo _ _
rem -------------------------------------------------------

rem Change to Repo directory (Muss existieren!)
cd /d "%REPO_DIR%"

rem (Optional) Set Git ssH-Command
set "GIT_ssH_COMMAND=ssh -i "%KEY_PATH%" -o IdentitiesOnly=yes"

rem *** ENTFERNT: BARE REPO INITIALISIERUNG ***
rem *** ENTFERNT: REPO INITIALISIERUNG (git init) ***
rem *** ENTFERNT: BRANCH UMBENENNUNGS-LOGIK (da 'main' nun Standard ist) ***
rem *** ENTFERNT: REMOTE ADD/SET URL LOGIK (da 'origin' nun existiert) ***


rem   set FOLDERS=FolderA "Folder With Spaces" FolderC
if "%FOLDERS%"=="" (
  echo FOLDERS is empty - running: git add -A stage everything including deletions
  git add -A
) else (
  rem Otherwise add each specified folder
  echo FOLDERS defined: %FOLDERS%
  for %%F in (%FOLDERS%) do (
    if exist "%%~F" (
      echo git add "%%~F"
      git add "%%~F"
    ) else (
      echo Folder "%%~F" does not exist - skipping.
    )
  )
)



	
	
rem   newcode ---idxq_3109---2026_01_14- files in .gitignore never send to github
call git_refresh_index.bat



rem Optional: show what is staged
git status --short


rem *** ENTFERNT: AUFRUF DER AutoIt  (nur fuer Erst-Erstellung) ***


rem Check if anything is staged, and CREATE COMMIT / TAG (Part 1)
git diff --cached --quiet
if errorlevel 1 (
    echo Changes are staged, creating Commit...
    git commit -m "%COMMIT_MSG%"
    if errorlevel 1 (
        echo Commit failed.
        timeout /t 222
        exit /b 1
    )
    echo Commit successful.
    echo   -

    rem Create tag with custom message
    echo  * creating Tag %TAG_NAME% with message "%TAG_MSG_USER%"...
    git tag -a "%TAG_NAME%" -m "%TAG_MSG_USER%"
    if errorlevel 1 (
        echo Tag creation failed.
        timeout /t 222
        exit /b 1
    )
    echo Tag %TAG_NAME% successfully created.
    echo.

    rem #######################################################
    rem START: BARE-REPO PUSH (Part 1: Push to local Bare Repo)
    rem #######################################################
    echo WARNING: Now pushing to local Bare Repo %BARE_DIR%.
    if /I "y"=="y" (
        echo Pushing Branch %BRANCH% to %BARE_DIR% ...
        git push "%BARE_DIR%" %BRANCH%
        if errorlevel 1 (
            echo Push of Branch to BARE_DIR failed.
            timeout /t 222
            exit /b 1
        )

        rem Push Tags
        echo Pushing Tag %TAG_NAME% to %BARE_DIR%...
        git push "%BARE_DIR%" "%TAG_NAME%"
        if errorlevel 1 (
            echo Push of Tag to BARE_DIR failed.
            timeout /t 222
            exit /b 1
        )

        echo  -
        echo ########################################
        echo Push and Tag Push to BARE_DIR %prj% successful.
        echo  -

    ) else (
        echo BARE Push aborted.
    )

    rem #######################################################
    rem START: REMOTE PUSH (Part 2: Push to external Remote %REMOTE%) GITHUB
    rem #######################################################
    echo -


    echo WARNING: In the next step, a force-push to REMOTE %REMOTE% will be DO
    if /I "y"=="y" (
        echo Pushing Branch %BRANCH% to %REMOTE% --force ...
        git push %REMOTE% %BRANCH% --force
        if errorlevel 1 (
            echo Push of Branch to %REMOTE% failed.
            timeout /t 222
            exit /b 1
        )

        rem Push Tags
        echo Pushing Tag %TAG_NAME% to %REMOTE%...
        git push %REMOTE% "%TAG_NAME%"
        if errorlevel 1 (
            echo Push of Tag to %REMOTE% failed.
            timeout /t 222
            exit /b 1
        )

        echo  -
        echo ########################################
        echo Force-push and Tag Push %prj% to github REMOTE %REMOTE% successful.
        echo  -


    ) else (
        echo REMOTE Push aborted. !No push!  
    )

) else (
    echo No changes to commit.
)

:ENDE
timeout /t 222
ENDLOCAL
exit /b 0
