#Requires AutoHotkey v2.0


; ============================================================================
; Funktion
; ============================================================================
;
; Ctrl halten
;   + LButton drücken
;   + Maus >= 80 px bewegen
;   + LButton loslassen
;   → Numpad2
;
; AltGr halten
;   + LButton drücken
;   + Maus >= 80 px bewegen
;   + LButton loslassen
;   → Numpad3
;
; LAlt halten
;   + LButton drücken
;   + Maus >= 80 px bewegen
;   + LButton loslassen
;   → Numpad4
;
; Die Modifier-Taste bleibt beim Loslassen von LButton gedrückt.
;
; AltGr = RAlt
; AltGr darf NICHT zusätzlich Ctrl oder Alt auslösen.


; ----------------------------------------------------------------------------
; Einstellungen
; ----------------------------------------------------------------------------

DRAG_THRESHOLD := 80


; ----------------------------------------------------------------------------
; Status
; ----------------------------------------------------------------------------

global startX := 0
global startY := 0
global dragModifier := ""


; ============================================================================
; Funktionen
; ============================================================================

IsMouseDrag(startX, startY) {
    global DRAG_THRESHOLD

    try MouseGetPos(&currentX, &currentY)
    catch
        return false

    deltaX := Abs(currentX - startX)
    deltaY := Abs(currentY - startY)

    return (
        deltaX >= DRAG_THRESHOLD
        || deltaY >= DRAG_THRESHOLD
    )
}


; ============================================================================
; LButton DOWN
; ============================================================================
;
; Beim Drücken der linken Maustaste:
;   1. Modifier bestimmen
;   2. Mausposition speichern
;

~*LButton::{
    global startX, startY
    global dragModifier

    dragModifier := ""

    ; ------------------------------------------------------------------------
    ; AltGr hat höchste Priorität.
    ;
    ; Windows kann AltGr intern zusätzlich als Ctrl behandeln.
    ; Deshalb MUSS RAlt zuerst geprüft werden.
    ; ------------------------------------------------------------------------

    if GetKeyState("RAlt", "P") {
        dragModifier := "AltGr"
    }

    ; ------------------------------------------------------------------------
    ; Linkes Alt
    ; ------------------------------------------------------------------------

    else if GetKeyState("LAlt", "P") {
        dragModifier := "Alt"
    }

    ; ------------------------------------------------------------------------
    ; Ctrl
    ;
    ; Wird nur verwendet, wenn RAlt/AltGr NICHT gedrückt ist.
    ; ------------------------------------------------------------------------

    else if (
        GetKeyState("LCtrl", "P")
        || GetKeyState("RCtrl", "P")
    ) {
        dragModifier := "Ctrl"
    }

    ; Kein gewünschter Modifier gedrückt
    if (dragModifier = "")
        return

    try MouseGetPos(&startX, &startY)
    catch {
        dragModifier := ""
        return
    }
}


; ============================================================================
; LButton UP
; ============================================================================
;
; Beim Loslassen:
;   1. prüfen, ob ein passender Drag gestartet wurde
;   2. prüfen, ob Maus >= 80 px bewegt wurde
;   3. entsprechende Numpad-Taste senden
;

~*LButton Up::{
    global startX, startY
    global dragModifier

    if (dragModifier = "")
        return

    modifier := dragModifier

    ; Status sofort zurücksetzen
    dragModifier := ""

    if !IsMouseDrag(startX, startY)
        return


    ; ------------------------------------------------------------------------
    ; Ctrl → Numpad2
    ; ------------------------------------------------------------------------

    if (modifier = "Ctrl") {

        ; Sicherheit:
        ; AltGr darf niemals Ctrl auslösen.
        if GetKeyState("RAlt", "P")
            return

        Send "{Numpad2}"
        return
    }


    ; ------------------------------------------------------------------------
    ; AltGr → Numpad3
    ; ------------------------------------------------------------------------

    if (modifier = "AltGr") {
        Send "{Numpad3}"
        return
    }


    ; ------------------------------------------------------------------------
    ; LAlt → Numpad4
    ; ------------------------------------------------------------------------

    if (modifier = "Alt") {
        Send "{Numpad4}"
        return
    }
}