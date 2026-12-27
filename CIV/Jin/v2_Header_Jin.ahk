#Requires AutoHotkey v2.0

; ###########################################################################
; ##############                  HEADER                     ################
; ###########################################################################

; #    Win Key
; !    Alt Key
; ^    Ctrl Key 
; +    Shift Key
; <^>! AltGR Key

; KeyHistory 0

; --- Restart aller AHK Prozesse ---------------------------------------------

; Numpad3::{
;     Run('powershell.exe -NoProfile -Command "Get-Process AutoHotkey* -ErrorAction SilentlyContinue | Stop-Process -Force"', , "Hide")
; }


; ##############################################################################
; ######## Tab Capslock ########################################################
; ##############################################################################

; --- TAB :: Das goldene Zelt (2x Numpad6)  -----------------------------------

; #InputLevel 1
; Tab::
; {
;     Send "{Numpad6}{Numpad6}"
; }

; --- PrintScreen wird zu Tab --------------------------------------------

#InputLevel 0
PrintScreen::
{
    Send "{Tab}"
}
#InputLevel 0

; --- PrintScreen mit Modifiers blockieren -------------------------------
#PrintScreen::Return
^PrintScreen::Return
!PrintScreen::Return
+PrintScreen::Return
<^>!PrintScreen::Return

; --- CapsLock mit Modifiers blockieren -----------------------------------
#CapsLock::Return
^CapsLock::Return
!CapsLock::Return
+CapsLock::Return
<^>!CapsLock::Return

; --- CapsLock deaktivieren ------------------------------------------------
CapsLock::{
    SetCapsLockState("Off")
}

; --- Tab mit Modifiers blockieren ------------------------------------------
#Tab::Return
!Tab::Return
^Tab::Return
+Tab::Return
<^>!Tab::Return

; --- Esc mit Modifiers blockieren ------------------------------------------

; Esc & PrintScreen::Return
; PrintScreen & Esc::Return

; --- Esc und AltGr blockieren ------------------------------------------
<^>!Esc::Return

; --- Alt und F-Tasten blockieren ------------------------------------------
!F1::Return
!F2::Return
!F3::Return

#UseHook
     !F4::Return
#UseHook False

!F5::Return


; ###########################################################################
; ##############                  Enft                       ################
; ###########################################################################

$Delete::{
    Send "{Delete down}"
    Sleep 1000
    Send "{Delete up}"
}

; ###########################################################################
; ##############                 CTRL Fix                    ################
; ###########################################################################


; ~*Ctrl Up::{
;     if GetKeyState("Ctrl") && !GetKeyState("Ctrl","P")
;         SendEvent "{LCtrl up}{RCtrl up}"
; }


; ###########################################################################
; ##############                  Peep                       ################
; ###########################################################################


running := false  ; Status für das Piepen

F9::{
    global running
    running := !running
    SetTimer Peep, running ? 60000 : 0
}

Peep(){
    SoundBeep 1000, 400  ; 1000 Hz, 500 ms
}
