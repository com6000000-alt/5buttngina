@ECHO OFF
set "prj=dirtoallcode1file_api_charite"
:: set prj MUST in LINE 2 :: ws edit src prj-name-dir ::
REM *** IMPORTANT: The first 3 lines (including "set prj=...") used by  external software it interacts with.
rem !!!DO NOT CHANGE!!! ***
rem 5 create-bare-gitPUSH
set "cmdnam=R-click(TORTOISE git) ResetHard"
set "cmdnum=6"
SETLOCAL
rem  ;1gitPUSH 2barePUSH 3bare-gitPUSH 4BAreFETCH 5gitFETCH 6gitPUSH 7merge-NU-bare-gitFETCH 
rem  dummy 0barePUSH 1  8  9  10  12 
rem  --- Global Configuration (set once) ---
rem  new github/new   prj  wurde scheiss geaendert hmm also 2 param tabs 13 new tabs 14  qq66yy  
set "numtabs=14"
set "REPO_DIR=D:\ws\gitGit\source\workspaces\%prj%"
set "BARE_DIR=D:\ws\gitGit\source\local-bare-repos\%prj%.git"
set "BRANCH=main"
set "REMOTE=origin"
rem   ;newcode; all FOLDERS="" ai studio used top folder
rem   set FOLDERS= (without quotation marks or a value) - this removes it from the environment.
rem  set "FOLDERS=" 
set "FOLDERS=EDsrc main 55My %prj%"

rem *** FIX #1: GITHUBURL wird als Basis-URL OHNE %prj% definiert, fuer die saubere Remote-Logik ***
set "GITHUB_USER_URL=https://github.com/e6000000"
set "FULL_REMOTE_URL=%GITHUB_USER_URL%/%prj%"

set "KEY_PATH=%USERPROFILE%\.ssh\id_ed25519"

rem bevore gitpush copy gitPublic to 55My
rem after gitFetch copy gitPriv to 55My
mkdir  %REPO_DIR%\EDsrc\main\55My   2>nul
rem nu.    mkdir  %REPO_DIR%\EDsrc\gitPriv    2>nul
rem nu.    mkdir  %REPO_DIR%\EDsrc\gitPublic  2>nul 
 
mkdir  %BARE_DIR%         2>nul
git config --global init.defaultBranch main
git init --bare %BARE_DIR%
git branch -m master main    2>nul


REM Check if a custom commit message was passed
if "%COMMIT_MSG%"=="" (
    set "COMMIT_MSG=Auto-Commit %DATE% %TIME% see comments in file OLDCODE: NEWCODE: "
)

rem -------------------------------------------------------
rem 1) TAG GENERATION WITH PSEUDO-VERSIONING (datim_YYMM.DDHH.MMSS)
rem -------------------------------------------------------
set "YY=%DATE:~2,2%"
set "MON=%DATE:~5,2%"
set "DAY=%DATE:~8,2%"
set "H=%TIME:~0,2%"
if "%H:~0,1%"==" " set "H=0%H:~1,1%"
set "MIN=%TIME:~3,2%"
set "SEC=%TIME:~6,2%"
set /a BASEYY=24
set /a yearsSince = YY - BASEYY
if %yearsSince% LSS 0 set /a yearsSince=0
set /a SEC_DAY=24*3600
set /a SEC_MONTH=30*SEC_DAY
set /a SEC_YEAR=360*SEC_DAY
set /a mon = 1%MON% - 1
set /a day = 1%DAY% - 1
set /a hour = 1%H% - 1
set /a minute = 1%MIN% - 1
set /a second = 1%SEC% - 1
set /a total = yearsSince*SEC_YEAR + mon*SEC_MONTH + day*SEC_DAY + hour*3600 + minute*60 + second
set /a step = (total / 50) %% 1000000000
set /a step = step   -6521726
rem add /50 because it is ok no need tooo big numbers qq66yy
set /a step = step + 1000000
echo ver NR.  %step%
set "num=000000000%step%"
set "num=%num:~-9%"
rem "version=datim_ 890
set "version=creatbagit_%num:~0,3%.%num:~3,3%.%num:~6,3%"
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
