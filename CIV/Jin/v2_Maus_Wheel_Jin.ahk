#Requires AutoHotkey v2.0

; ============================================================================
; SHIFT + MAUSRAD RUNTER ZIEHEN
; ============================================================================


; ---------------------------------------------------------------------------
; Sende erst ein . und dann eeee mit Shift+WheelDown
; ---------------------------------------------------------------------------

global LastWheelDown := 0

+WheelDown::
{
    global LastWheelDown

    if (A_TickCount - LastWheelDown > 300)
        Send "{Blind}{Shift Up}{sc034}"

    LastWheelDown := A_TickCount

    Send "{Blind}{Shift Up}e"
}

~*Shift Up::
{
    global LastWheelDown
    LastWheelDown := 0
}





; CTRL Fix
if GetKeyState("Ctrl") && !GetKeyState("Ctrl","P") {
    SendEvent "{LCtrl up}{RCtrl up}"
    SendEvent "{LShift up}{RShift up}"
    SendEvent "{LAlt up}{RAlt up}"
}
