#Requires AutoHotkey v2.0

; ===========================================================================
; ====== Die 3 SuperTasten ==================================================
; ===========================================================================

; ------ Alt + RButton - Linienformation ------------------------------------
!RButton::{
    SendInput("y")
    Click("Right")
}

; ------ AltGr Click - Angriff ----------------------------------------------

; Up vllt anpassen

<^>!RButton Up::{
    Send "{<}"
    Click
}

; ------ Ctrl Click - Stopp -------------------------------------------------

^RButton::Send("+c")


; ------ DoppelKlick - Setze Map Marker Alt + a -------------------------------------------------

lastCtrl  := 0
lastAlt   := 0
lastAltGr := 0

; ------ Doppel Ctrl -> Alt+A -----------------------------------------------

~LCtrl Up::{
    global lastCtrl

    ; AltGr nicht als Ctrl behandeln
    if GetKeyState("RAlt", "P") {
        lastCtrl := 0
        return
    }

    now := A_TickCount

    if (now - lastCtrl < 300)
        Send("!a")

    lastCtrl := now
}

; ------ Doppel AltGr -> Alt+S ----------------------------------------------

~RAlt Up::{
    global lastAltGr

    now := A_TickCount

    if (now - lastAltGr < 300)
        Send("!s")

    lastAltGr := now
}

; ------ Doppel Alt -> Alt+D ------------------------------------------------

~LAlt Up::{
    global lastAlt

    now := A_TickCount

    if (now - lastAlt < 300)
        Send("!d")

    lastAlt := now
}


; ###########################################################################
; ##############                 CTRL Fix                    ################
; ###########################################################################


; ~*Shift Up::{
;     SendInput "{LShift up}{RShift up}"
; }

; ~*Shift Up::{
;     if GetKeyState("Ctrl") && !GetKeyState("Ctrl","P")
;         SendEvent "{LCtrl up}{RCtrl up}"
;         SendEvent "{LCtrl up}{RCtrl up}"

~*Shift Up::{       
    if GetKeyState("Shift") && !GetKeyState("Shift","P") {
        SendEvent "{LShift up}{RShift up}"
        SendInput "{LShift up}{RShift up}"
    }
}





; ------ Shift Click - Dummy ------------------------------------------------
;
; Belegt durch ShiftClick des Games