#Requires AutoHotkey v2.0

; ---------------------------------------------------------------------------
; Wenn TC ausgewählt, sende ein e mit Ctrl+WheelDown
; ---------------------------------------------------------------------------

tc := false

$sc029::{
    global ca, cs, cd, tc
    tc := true, ca := false,  cs := false, cd := false
    Send "{Blind}{sc029}"         ; normal ^
}

#HotIf tc && GetKeyState("Ctrl","P")
    ^WheelDown::Send "e"
#HotIf


~*Ctrl Up::{
    global tc
    tc := false              ; Mode aus, sobald Ctrl losgelassen wird


; CTRL Fix
if GetKeyState("Ctrl") && !GetKeyState("Ctrl","P")
    SendEvent "{LCtrl up}{RCtrl up}"
    SendEvent "{LShift up}{RShift up}"
    SendEvent "{LAlt up}{RAlt up}"
}
