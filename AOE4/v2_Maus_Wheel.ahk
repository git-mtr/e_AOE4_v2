#Requires AutoHotkey v2.0


; ---------------------------------------------------------------------------
; Wenn Archer ausgewählt, sende ein q mit WheelDown
; ---------------------------------------------------------------------------

; ca → CTRL Archer
; cs → CTRL Stable
; cd → CTRL Kaserne


ca := false

$^a::{
    global ca, cs, cd
    ca := true, cs := false, cd := false
    Send "{Blind}^a"
}

#HotIf ca && GetKeyState("Ctrl", "P")
    ^WheelDown::Send "q"
#HotIf


; ---------------------------------------------------------------------------

cs := false

$^s::{
    global ca, cs, cd
    cs := true, ca := false, cd := false
    Send "{Blind}^s"
}

#HotIf cs && GetKeyState("Ctrl", "P")
    ^WheelDown::Send "q"
#HotIf


; ---------------------------------------------------------------------------

cd := false

$^d::{
    global ca, cs, cd
    cd := true, ca := false, cs := false
    Send "{Blind}^d"
}

#HotIf cd && GetKeyState("Ctrl", "P")
    ^WheelDown::Send "q"
#HotIf



; ============================================================================
; Sobald Ctrl losgelassen wird: alle Modi deaktivieren
; ============================================================================

~*Ctrl Up::{
    global ca, cd, cs

    ca := false
    cd := false
    cs := false
}


; ============================================================================
; SHIFT + MAUSRAD HOCH | Schlenner die Quere flushen
; ============================================================================

+WheelUp::
{
    Loop 10
    {
        Send "."
        Sleep 10
    }
}


; ============================================================================
; STANDARD MAUSRAD HOCH
; ============================================================================

WheelUp::Send "{sc034}"


; #### Alt ####
; WheelDown::Send "{sc01B}"
; + = sc01B → senden: Send "{sc01B}"
; . = sc034 → senden: Send "{sc034}"


; ============================================================================
; STANDARD MAUSRAD RUNTER - Beep
; ============================================================================

BeepEnabled := false
BeepLastPlus := A_TickCount


; Shift + F11 = Beep einschalten
+F11::
{
    global BeepEnabled, BeepLastPlus

    BeepEnabled := true
    BeepLastPlus := A_TickCount

    SetTimer(CheckBeepLastPlus, 500)
}


; F11 = Beep ausschalten
F11::
{
    global BeepEnabled

    BeepEnabled := false
    SetTimer(CheckBeepLastPlus, 0)
}


; ============================================================================
; MAUSRAD RUNTER
;
; sc01B wird IMMER gesendet.
; Wenn Beep aktiviert ist, wird zusätzlich der 20-Sekunden-Timer zurückgesetzt.
; ============================================================================

WheelDown::
{
    global BeepEnabled, BeepLastPlus

    Send "{sc01B}"

    if (BeepEnabled)
        BeepLastPlus := A_TickCount
}


; ============================================================================
; BEEP PRÜFEN
; ============================================================================

CheckBeepLastPlus()
{
    global BeepEnabled, BeepLastPlus

    if (!BeepEnabled)
        return

    if (A_TickCount - BeepLastPlus > 20000)
    {
        SoundBeep(600, 400)
    }
}

