#Region ;**** Directives created by AutoIt3Wrapper_GUI ****
#AutoIt3Wrapper_Icon=..\..\..\..\..\..\..\..\icon\5i.ico
#AutoIt3Wrapper_Outfile=5buttnGUI_2555x86.exe
#AutoIt3Wrapper_Outfile_x64=5buttnGUI_2555.exe
#AutoIt3Wrapper_UseX64=y
#EndRegion ;**** Directives created by AutoIt3Wrapper_GUI ****
;IF GUI: GUISetIcon("..\..\..\..\..\..\..\..\icon\5i.ico")  ;;//  will change icon   ;;//   GUISetIcon("D:\icon\5i.ico")
GUISetIcon("D:\icon\5i.ico")   ;;//   GUISetIcon("D:\icon\5i.ico")


Global $VER = '2969'  ; 2555 add gitDel open the web site und sam sendkeys   ---idxq_2995---2026_01_03---09_21_53

; --- 1. Global Variables: Paths & Settings ---   ;old;   $VER = '2020'   ---idxq_2969---2025_12_23---23_27_45


Global  $gPRJ   ;;//   ver 2555
Global $andVER = '-' & $VER & '.bat'
Global $sScriptDir = @ScriptDir
ConsoleWrite('@@ Debug(' & @ScriptLineNumber & ') : $sScriptDir = ' & $sScriptDir & @CRLF & '>Error code: ' & @error & @CRLF)

Global $sRepoPath = "D:\ws\gitGit\source\workspaces\tst29"
Global $sTortoisePath = "C:\Program Files\TortoiseGit\bin\TortoiseGitProc.exe"
Global $OpenSelectedFilesInEditors_exe = 'D:\ws\gitGit\source\workspaces\OpenSelectedFilesInEditorsAU3\EDsrc\main\55My\OpenSelectedFilesInEditors.exe'

; --- 2. Global Variables: Project Logic ---
Global $hGUI, $hPrjName, $hCommitMsg
Global $prjInit = 'dummy'      ; Default global fallback
Global $sPrjPathWsMain = ''    ; Path calculated on demand
Global $sPathParent = 'D:\ws\gitGit\source\workspaces\'
Global $sPathSub = '\EDsrc\main\'
;; $sPrjPathWsMain = $sPathParent & $prjGUI & $sPathSub
;; $sPrjPathWsMain = 'D:\ws\gitGit\source\workspaces\' & $prjGUI & '\EDsrc\main\'

Global $browseREPO = 0
; Global Button Handles
Global $nBtn1, $nBtn2, $nBtn3, $nBtn4, $nBtn5, $nBtn6, $nBtn8, $nBtn9, $nBtn10, $nBtn11
Global $sBat0, $sBat1, $sBat2, $sBat3, $sBat4, $sBat5, $sBat6, $sBat7, $sBat8, $sBat9, $sBat10, $sBat11, $sBat12, $sBat13, $sBat14, $sBat15, $sBat16, $sBat17, $sBat18
Global $hTooltipTimer = 0



#include <GUIConstantsEx.au3>
#include <ButtonConstants.au3>
#include <MsgBoxConstants.au3>
#include <Array.au3>
#include <WinAPI.au3>
#include <Debug.au3>
#include "DirToAll_GetSetArr-MIN-2969.au3"


Global $nam[22]
;~ 					; --- 3. Array for call script.bat Names OR Button Names  ;;//  qq66yy
;~ 					;--- oldcode
;~ 					$nam[0]
;~ 					$nam[1] = 'barePUSH'                   ; (WS -> BARE)
;~ 					$nam[2] = 'bare-gitPUSH'               ; (WS -> BARE and GITHUB)
;~ 					$nam[3] = 'bareFETCH'                    ; (BARE -> WS HARDPULL LATEST)
;~ 					$nam[4] = 'gitFETCH'                        ; (GITHUB -> WS HARDPULL LATEST)
;~ 					$nam[5] = 'create-bare-gitPUSH'         ; (Initialisierung)
;~ 					;old 6 git push  new 6 nu  0 git-push
;~ 					$nam[6] = 'gitPUSH'                           ; nu. only update, not run (WS -> GITHUB)
;~ 					$nam[6] = ''                           ; nu. only update, not run (WS -> GITHUB)
;~ 					$nam[7] = 'merge-NU-bare-gitFETCH'     ; merge-NU-bare-gitFETCH-2020.bat
;~ 					$nam[8]
;~ 					$nam[9]
;~ 					$nam[10]
;~ 					; --- old end
;
;
;
; --- 3. Array for call script.bat Names OR Button Names  ;;//  qq66yy
;

;note; Func _UpdateAllBatFiles($sNewPrj)  ;; Local $aBatFiles[6] = [$sBat0, $sBat1, $sBat2, $sBat3, $sBat4, $sBat5]
$nam[0] = 'gitPUSH'             ; only update, not run (WS -> GITHUB)   	;**cmd bat
$nam[1] = 'barePUSH'            ; (WS -> BARE)                       		;**cmd bat
$nam[2] = 'bare-gitPUSH'        ; (WS -> BARE and GITHUB)                   ;**cmd bat
$nam[3] = 'bareFETCH'           ; (BARE -> WS HARDPULL LATEST)              ;**cmd bat
$nam[4] = 'gitFETCH'            ; (GITHUB -> WS HARDPULL LATEST)            ;**cmd bat
$nam[5] = 'create-bare-gitPUSH' ; (Initialization)                       	;**cmd bat
$nam[7] = 'merge-NU-bare-gitFETCH'   ;cmd bat BUT no buttn                  ;**cmd bat

;--- no cmd bat file only names---
$nam[6] = "R-click(TORTOISE git) ResetHard"

$nam[17] = "nu-TORTOISE-Bare-Git-same" ;; changed from 7 to 17 for buttn only , no mames  qq66yy

$nam[8] = 'RESET to prj (updat bat)'
$nam[9] = 'openDirGitGitEDsrcMain prj'   ; add browse web repo
$nam[10] = 'OpenSelectInVSC_Notpp_AU3'
;old no more in code
$nam[11] = 'DEL web repo'   ; NU no merge ??
 ;nu. $nBtn0  $nBtn7 $nBtn8 $nBtn11  no cmd  only btn names maybe   find "6  find buttn  find names
$nam[12] = 'BROWSE web repo'   ; in 9  openDirGitgitED

Func _UpdateAllBatFiles($sNewPrj)  ;; Local $aBatFiles[6] = [$sBat0, $sBat1, $sBat2, $sBat3, $sBat4, $sBat5]
    Local $aBatFiles[6] = [$sBat0, $sBat1, $sBat2, $sBat3, $sBat4, $sBat5]
    Local $aLines, $iCount = 0
    Local $notepadfiles = ""
    Local $i, $sFilePath

    If $sNewPrj = "" Then
		ConsoleWrite('@@ Debug(' & @ScriptLineNumber & ') : Project ID must not be empty!= ' &  @CRLF & '>Error code: ' & @error & @CRLF) ;### Debug Console
        MsgBox($MB_ICONERROR + $MB_OK, "Error", @ScriptLineNumber &"Project ID must not be empty!")
        Return
    EndIf

    For $i = 0 To UBound($aBatFiles) - 1
        $sFilePath = $aBatFiles[$i]

        ; 1. Read file into array
        If Not f2a($sFilePath, $aLines) Then
            ConsoleWrite('@@ Debug(' & @ScriptLineNumber & ') : $sFilePath = ' & $sFilePath & @CRLF & '>Error code: ' & @error & @CRLF) ;### Debug Console
            MsgBox($MB_ICONERROR + $MB_OK, "Error", @ScriptLineNumber &"Error reading file: " & $sFilePath)

			ContinueLoop
        EndIf

        ; 2. Modify array (Sets 'set "prj=xxx"' in line 2)
        SETprj($sNewPrj, $aLines)

        ; 3. Write array back to file
        If Not a2f($sFilePath, $aLines) Then
            ConsoleWrite('@@ Debug(' & @ScriptLineNumber & ') : $sFilePath = ' & $sFilePath & @CRLF & '>Error code: ' & @error & @CRLF) ;### Debug Console
           MsgBox($MB_ICONERROR + $MB_OK, "Error", @ScriptLineNumber &"Error writing file: " & $sFilePath)

		   ContinueLoop
        EndIf

        $notepadfiles &= ' "' & $aBatFiles[$i] & '"'
        $iCount += 1
    Next

    Run('notepad++.exe -multiInst -nosession' & $notepadfiles)

    ToolTip(@ScriptLineNumber & " Success" & @CRLF & _
            "Count: " & $iCount & " Batch files updated" & @CRLF & _
            "PRJ: '" & $sNewPrj & "'", 0, 0, "Batch Status", 1)

    $hTooltipTimer = TimerInit()
EndFunc



; gen filenames $sBat0 ... til ... $sBat11
; if 0 then do not use oldcode:
If 0 Then
;note; Func _UpdateAllBatFiles($sNewPrj)  ;; Local $aBatFiles[6] = [$sBat0, $sBat1, $sBat2, $sBat3, $sBat4, $sBat5]
Global $sBat0 = $sScriptDir & '\0' & $nam[0] & $andVER
Global $sBat1 = $sScriptDir & '\1' & $nam[1] & $andVER
Global $sBat2 = $sScriptDir & '\2' & $nam[2] & $andVER
Global $sBat3 = $sScriptDir & '\3' & $nam[3] & $andVER
Global $sBat4 = $sScriptDir & '\4' & $nam[4] & $andVER
Global $sBat5 = $sScriptDir & '\5' & $nam[5] & $andVER

Global $sBat6 = $sScriptDir & '\6' & $nam[6] & $andVER
Global $sBat7 = $sScriptDir & '\7' & $nam[7] & $andVER
Global $sBat8 = $sScriptDir & '\8' & $nam[8] & $andVER
Global $sBat9 = $sScriptDir & '\9' & $nam[9] & $andVER
Global $sBat10 = $sScriptDir & '\10' & $nam[10] & $andVER
Global $sBat11 = $sScriptDir & '\11' & $nam[11] & $andVER

Endif
;oldcode end


if 1 Then  ;use newcode=1
		;newcode:
		; please rewrite with a loop:
		;generiere die filenames in einer loop
		;das ergebnis der namen  $sBat0 ... til ... $sBat11  muss 1000% das selbe sein wie mit dem oldcode  dass heisst der nachfolgende code merkt 0 komma  nix  keine aenderung
		;  bitte schreibe zuerst deine gedanken , deine art von loop code varianten , ich entscheide welche variante , mir ist wichtig: kurzer klarer code und trotzdem gut lesbar, es kommt nicht auf speed oder ram an sondern klarheit (die oberen zeilen fuer jeden filenamen ist wohl an einfach und klar nicht zu toppen
		; noch fragen?    dann schreib deine versionen varianten fuer die loop
		;
		;
		; --- gemini --- Deklaration am Anfang (damit MustDeclareVars zufrieden ist) ---
		;Logik: Assign nimmt den Namen der Variable als Text (z.B. "sBat0") und weist den Wert zu. Die Flag 2 sorgt dafür, dass sie Global ist.
		; nu. Btn0_HandleBtn0_git_Push have no buttn


		Global $sBat0, $sBat1, $sBat2, $sBat3, $sBat4, $sBat5, $sBat6, $sBat7, $sBat8, $sBat9, $sBat10, $sBat11
            ;note; Func _UpdateAllBatFiles($sNewPrj)  ;; Local $aBatFiles[6] = [$sBat0, $sBat1, $sBat2, $sBat3, $sBat4, $sBat5]

			For $i = 0 To 7
				; Assign findet die grade erzeugten existierenden Global   und füllt sie
				Assign("sBat" & $i, $sScriptDir & '\' & $i & $nam[$i] & $andVER, 2)
			Next


Endif   ;use newcode=1


;---
;---
;--- ****************************************************
;
; Entry Point
_Main()

Func _Main()
    Local $nMsg

    _CreateGUI()

    ; --- Main Event Loop ---
    While 1
        $nMsg = GUIGetMsg()

        ; OPTIMIZATION: We do NOT read the GUI here anymore.
        ; We read it only when a button is actually pressed.

        Switch $nMsg
            Case $GUI_EVENT_CLOSE
                ExitLoop

            Case $nBtn1
                _HandleBtn1_Push()

            Case $nBtn2
                _HandleBtn2_Push()

            Case $nBtn3
                _HandleBtn3_Fetch()

            Case $nBtn4
                _HandleBtn4_Fetch()

            Case $nBtn5
                _HandleBtn5_Create()

            Case $nBtn6
                _HandleBtn6_Tortoise()

            Case $nBtn8
                _HandleBtn8_Reset()

            Case $nBtn9
                _HandleBtn9_OpenDir()    ;  add browse web repo

            Case $nBtn10
                _HandleBtn10_OpenEditors()

			Case $nBtn11
                _HandleBtn11_OpenGitWebDEL()


        EndSwitch

        _CheckTooltipTimer()
        Sleep(22)
    WEnd

    GUIDelete($hGUI)
EndFunc

Func _CreateGUI()
    Local $iMargin = 15
    Local $iBtnWidth = 240
    Local $iBtnHeight = 28
    Local $iBtnSpacing = 8
    Local $iEditSectionHeight = 3 * $iBtnHeight
    Local $iEditControlHeight = (3 * $iBtnHeight) - 25
    Local $iGUIHeight = (24 * $iBtnHeight)
    Local $iGUIWidth = $iBtnWidth + (2 * $iMargin)
    Local $iCurrentY = $iMargin
    Local $prjBat ; Local variable for value read from Batch

    $hGUI = GUICreate("5ButtnGina 2555 GIT 1click repo", $iGUIWidth, $iGUIHeight)
    GUISetFont(9, 400, 0, "Tahoma")   ;;//   GUISetIcon("D:\icon\5i.ico")
    GUISetIcon("D:\icon\5i.ico")

    ; --- Section 1: Project ID ---
    GUICtrlCreateLabel("Projekt ID:", $iMargin, $iCurrentY, 66, 20)

    ; READ initial name from disk (Batch file) ONCE at startup
    $prjBat = readBatPrj($sBat1)

    ; WRITE initial name to GUI Edit Control
    $hPrjName = GUICtrlCreateEdit($prjBat, $iMargin, $iCurrentY + 20, $iBtnWidth, $iEditControlHeight)
    GUICtrlSetBkColor($hPrjName, 0xF0F0F0)

    $iCurrentY += $iEditSectionHeight

    ; Button 8 (Reset) is TOP  ser prj  name to cmd bat
    $nBtn8 = GUICtrlCreateButton($nam[8], $iMargin, $iCurrentY, $iBtnWidth, $iBtnHeight)
    $iCurrentY += $iBtnHeight + $iBtnHeight + $iBtnHeight

    ; --- Section 2: Head Msg Commit ---
    GUICtrlCreateLabel("Head msg Commit:", $iMargin, $iCurrentY, $iBtnWidth, 20)
    $hCommitMsg = GUICtrlCreateEdit("* Head msg", $iMargin, $iCurrentY + 20, $iBtnWidth, $iEditControlHeight)
    $iCurrentY += $iEditSectionHeight + $iBtnSpacing

    ; --- Section 3 & 4: Buttons ---

	 ;nu. $nBtn0  $nBtn7 $nBtn8 $nBtn11  no cmd  only btn names maybe   find "6  find buttn  find names

    $nBtn1 = GUICtrlCreateButton("to 1 " & $nam[1], $iMargin, $iCurrentY, $iBtnWidth, $iBtnHeight)
    $iCurrentY += $iBtnHeight + $iBtnSpacing

    $nBtn2 = GUICtrlCreateButton("to 2 " & $nam[2], $iMargin, $iCurrentY, $iBtnWidth, $iBtnHeight)
    $iCurrentY += $iBtnHeight + $iBtnSpacing

    $nBtn3 = GUICtrlCreateButton("latest from 3 " & $nam[3], $iMargin, $iCurrentY, $iBtnWidth, $iBtnHeight)
    $iCurrentY += $iBtnHeight + $iBtnSpacing

    $nBtn4 = GUICtrlCreateButton("latest from 4 " & $nam[4], $iMargin, $iCurrentY, $iBtnWidth, $iBtnHeight)
    $iCurrentY += $iBtnHeight + $iBtnSpacing
    $iCurrentY += $iBtnHeight

    $nBtn5 = GUICtrlCreateButton("5 " &$nam[5], $iMargin, $iCurrentY, $iBtnWidth, $iBtnHeight)
    $iCurrentY += $iBtnHeight + $iBtnSpacing

    $nBtn6 = GUICtrlCreateButton("6 "&" "&$nam[6], $iMargin, $iCurrentY, $iBtnWidth, $iBtnHeight)
    $iCurrentY += $iBtnHeight + $iBtnSpacing + $iBtnHeight

     ;nu. $nBtn0  $nBtn7 $nBtn8 $nBtn11  no cmd  only btn names maybe   find "6  find buttn  find names

    $nBtn9 = GUICtrlCreateButton("9 "&" "&$nam[9]&" ", $iMargin, $iCurrentY, $iBtnWidth, $iBtnHeight)
    $iCurrentY += $iBtnHeight + $iBtnSpacing

    $nBtn10 = GUICtrlCreateButton("10 "&" "&$nam[10], $iMargin, $iCurrentY, $iBtnWidth, $iBtnHeight)
    $iCurrentY += $iBtnHeight + $iBtnSpacing


    $nBtn11 = GUICtrlCreateButton("11 "&" "&$nam[11], $iMargin, $iCurrentY, $iBtnWidth, $iBtnHeight)
    $iCurrentY += $iBtnHeight + $iBtnSpacing

    GUISetState(@SW_SHOW, $hGUI)
    GUICtrlSetState($hPrjName, $GUI_FOCUS)
EndFunc

; --- Event Handlers ---

;Func;  ;nu. Btn0_HandleBtn0_git_Push have no buttn
Func _HandleBtn1_Push()
    Local $sCommitMsg = GUICtrlRead($hCommitMsg)
    Local $prjGUI = GUICtrlRead($hPrjName) ; Read GUI now
    $prjGUI = saniNam($prjGUI)             ; Sanitize
    _RunBatWithCommitMsg($sBat1, $sScriptDir, $sCommitMsg, $prjGUI)
EndFunc

Func _HandleBtn2_Push()
    Local $sCommitMsg = GUICtrlRead($hCommitMsg)
    Local $prjGUI = GUICtrlRead($hPrjName) ; Read GUI now
    $prjGUI = saniNam($prjGUI)
    _RunBatWithCommitMsg($sBat2, $sScriptDir, $sCommitMsg, $prjGUI)
EndFunc

Func _HandleBtn3_Fetch()
    Local $prjGUI = GUICtrlRead($hPrjName)
    $prjGUI = saniNam($prjGUI)
    _RunBatWithPrj($sBat3, $sScriptDir, $prjGUI)
EndFunc

Func _HandleBtn4_Fetch()
    Local $prjGUI = GUICtrlRead($hPrjName)
    $prjGUI = saniNam($prjGUI)
    _RunBatWithPrj($sBat4, $sScriptDir, $prjGUI)
EndFunc

Func _HandleBtn5_Create()
    Local $prjGUI = GUICtrlRead($hPrjName)
    $prjGUI = saniNam($prjGUI)
    _RunBatWithPrj($sBat5, $sScriptDir, $prjGUI)
EndFunc

Func _HandleBtn6_Tortoise()
    Local $prjGUI = GUICtrlRead($hPrjName)
    $prjGUI = saniNam($prjGUI)
    Local $sBaseRepoPath = StringReplace($sRepoPath, "tst29", $prjGUI)
    _RunTortoiseLog($sBaseRepoPath)
EndFunc

Func _HandleBtn8_Reset()
    Local $prjGUI = GUICtrlRead($hPrjName)
    $prjGUI = saniNam($prjGUI)
    _UpdateAllBatFiles($prjGUI) ; Pass GUI value to be written to BAT
EndFunc

Func _HandleBtn9_OpenDir()
    Local $prjGUI = GUICtrlRead($hPrjName)
	$gPRJ = $prjGUI   ;;//   for 2555 DEL web repo
    $prjGUI = saniNam($prjGUI)

    ; Derive path using the current GUI value
	$sPrjPathWsMain = $sPathParent & $prjGUI & $sPathSub
    ;; $sPrjPathWsMain = 'D:\ws\gitGit\source\workspaces\' & $prjGUI & '\EDsrc\main\'
    ConsoleWrite('@@ Debug(' & @ScriptLineNumber & ') : $sPrjPathWsMain = ' & $sPrjPathWsMain & @CRLF & '  parent  ||  prj  ||  sub ' &  @crlf & $sPathParent & @CRLF & $prjGUI & @CRLF & $sPathSub & @CRLF &'>Error code: ' & @error & @CRLF)
    ShellExecute($sPrjPathWsMain)
    ;ShellExecute('https://github.com/e6000000?tab=repositories')  ; standardbrowser
	Run('"C:\Program Files\Google\Chrome\Application\chrome.exe" --profile-directory="Profile 1" "https://github.com/e6000000?tab=repositories"')

EndFunc

Func _HandleBtn10_OpenEditors()
    ShellExecute($OpenSelectedFilesInEditors_exe)
EndFunc


Func _HandleBtn11_OpenGitWebDEL()   ;; _HandleBtn10_OpenEditors()
    ;ShellExecute(' chrome.exe   https://github.com/e6000000/'&   $gPRJ  &'tst1/settings'  )
	$gPRJ = GUICtrlRead($hPrjName)
	Local $cmd = '"C:\Program Files\Google\Chrome\Application\chrome.exe"   "https://github.com/e6000000/'&   $gPRJ  &'/settings"'
	ConsoleWrite('@@ Debug(' & @ScriptLineNumber & ') : $cmd = ' & $cmd & @CRLF & '>Error code: ' & @error & @CRLF) ;### Debug Console


	RunWait( $cmd  )
	sleep(2000)
	Send("{PGDN 4}")
    ;Send("{TAB 18}") "pop pop ed vo m is c  h6.."
	Local  $poppop='m'&'is'&'ch'&'6'&'..'
	ClipPut('e6000000/'&   $poppop )
	sleep(55)
    ClipPut('e6000000/'&   $gPRJ )


	;; click click paste  "e6000000/tst1"
EndFunc
; --- Helper Functions ---

Func _CheckTooltipTimer()
    If $hTooltipTimer <> 0 And TimerDiff($hTooltipTimer) > 11000 Then
        ToolTip("")
        $hTooltipTimer = 0
    EndIf
EndFunc

Func _RunBatWithCommitMsg($sFilePath, $sWorkDir, $sCommitMsg, $sPrjID)
    Local $sTempBatPath, $hFileOpen

    If Not FileExists($sFilePath) Then
        MsgBox($MB_ICONERROR + $MB_OK, "Error", "File not found!" & @CRLF & $sFilePath)
        Return
    EndIf

    $sTempBatPath = @TempDir & "\temp_push.bat"
    $hFileOpen = FileOpen($sTempBatPath, 2)
    FileWrite($hFileOpen, "@echo off" & @CRLF)
    FileWrite($hFileOpen, 'set "prj=' & $sPrjID & '"' & @CRLF)
    FileWrite($hFileOpen, 'set "COMMIT_MSG=' & $sCommitMsg & '"' & @CRLF)
    FileWrite($hFileOpen, 'call "' & $sFilePath & '"' & @CRLF)
    FileClose($hFileOpen)

    Run($sTempBatPath, $sWorkDir)
EndFunc

Func _RunBatWithPrj($sFilePath, $sWorkDir, $sPrjID)
    Local $sTempBatPath, $hFileOpen

    If Not FileExists($sFilePath) Then
        MsgBox($MB_ICONERROR + $MB_OK, @ScriptLineNumber & " Error", "File not found!" & @CRLF & $sFilePath)
        Return
    EndIf

    $sTempBatPath = @TempDir & "\temp_run.bat"
    $hFileOpen = FileOpen($sTempBatPath, 2)
    FileWrite($hFileOpen, "@echo off" & @CRLF)
    FileWrite($hFileOpen, 'set "prj=' & $sPrjID & '"' & @CRLF)
    FileWrite($hFileOpen, 'call "' & $sFilePath & '"' & @CRLF)
    FileClose($hFileOpen)

    Run($sTempBatPath, $sWorkDir)
EndFunc

Func _RunTortoiseLog($sRepoPathLoc)
    Local $sCommand

    If Not FileExists($sTortoisePath) Then
        MsgBox($MB_ICONERROR + $MB_OK, "Error", "TortoiseGitProc.exe not found! Please adjust path." & @CRLF & $sTortoisePath)
        Return
    EndIf

    $sCommand = '/command:log /path:"' & $sRepoPathLoc & '"'
    Run('"' & $sTortoisePath & '" ' & $sCommand, "", @SW_SHOW)
EndFunc

Func readBatPrj($sFilename)
    Local $hFile, $sLine, $sPattern, $aMatch, $readPrj

    $hFile = FileOpen($sFilename, 0)
    If $hFile = -1 Then Return SetError(1, 0, "")

    FileReadLine($hFile, 1) ; Skip first line
    $sLine = FileReadLine($hFile, 2) ; Read second line
    FileClose($hFile)

    ; Extract project name: prj="value"
    $sPattern = 'prj=(.*?)"'
    $aMatch = StringRegExp($sLine, $sPattern, 1)

    If @error Or UBound($aMatch) = 0 Then
        Return SetError(2, 0, "")
    EndIf

    $readPrj = $aMatch[0]
    ConsoleWrite('@@ Debug(' & @ScriptLineNumber & ') : $readPrj = ' & $readPrj & @CRLF & '>Error code: ' & @error & @CRLF)

    Return $aMatch[0]
EndFunc

Func saniNam($s)
    $s = StringRegExpReplace($s, "[^A-Za-z0-9._-]", "")
    $s = StringRegExpReplace($s, "^[\.-]+", "")
    $s = StringRegExpReplace($s, "[\.-]+$", "")
    If StringLen($s) > 100 Then $s = StringLeft($s, 100)
    $s = StringLower($s)
    If $s = "" Then $s = "repooo"
    Return $s
EndFunc
