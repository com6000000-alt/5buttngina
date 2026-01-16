

;*** new ***
Global $nam[22]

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
$nam[9] = 'openDirGitGitEDsrcMain prj'
$nam[10] = 'OpenSelectInVSC_Notpp_AU3'
;old no more in code
$nam[11] = 'merge-NU-bare-gitFETCH'   ; NU no merge ??
 ;nu. $nBtn0  $nBtn7 $nBtn8 $nBtn11  no cmd  only btn names maybe   find "6  find buttn  find names


 #cs              ; in D:\ws\gitGit\source\workspaces\gitgit_auto\EDsrc\main\2460-ok-5buttnGUI\5buttnGUI-2460.au3
$nam[0] = 'gitPUSH'             ; nu. only update, not run (WS -> GITHUB)   0-old-6-new
$nam[1] = 'barePUSH'            ; (WS -> BARE)
$nam[2] = 'bare-gitPUSH'        ; (WS -> BARE and GITHUB)
$nam[3] = 'bareFETCH'           ; (BARE -> WS HARDPULL LATEST)
$nam[4] = 'gitFETCH'            ; (GITHUB -> WS HARDPULL LATEST)
$nam[5] = 'create-bare-gitPUSH' ; (Initialisierung)
$nam[6] = 'gitPUSH'             ; nu. only update, not run (WS -> GITHUB)   0-old-6-new
$nam[7] = 'merge-NU-bare-gitFETCH'   ;; merge-NU-bare-gitFETCH-2020.bat    11-old-7-new
$nam[8] = 'barePUSH'            ; (WS -> BARE) dummy
$nam[9] = 'barePUSH'            ; (WS -> BARE) dummy
$nam[10] = 'barePUSH'            ; (WS -> BARE) dummy
$nam[11] = 'merge-NU-bare-gitFETCH'   ;; merge-NU-bare-gitFETCH-2020.bat    11-old-7-new
$nam[12] = 'barePUSH'           ; (WS -> BARE) dummy

#ce

