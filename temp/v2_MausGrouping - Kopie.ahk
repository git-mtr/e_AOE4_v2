#Requires AutoHotkey v2.0

global altStartX := 0, altStartY := 0
global altgrStartX := 0, altgrStartY := 0
global ctrlStartX := 0, ctrlStartY := 0

; ============================================================================
; Gemeinsame Funktion
; ============================================================================

HandleSelection(startX, startY, assignGroup, selectGroup) {

    try MouseGetPos(&curX, &curY)
    catch
        return

    dx := Abs(curX - startX)
    dy := Abs(curY - startY)

    if (dx >= 80 || dy >= 80) {
        Send "+" assignGroup
    } else {
        Click 2
        Send "^" selectGroup
    }
}

; ============================================================================
; Alt + LButton -> Gruppe 4
; ============================================================================

#HotIf GetKeyState("Alt","P")
    && !GetKeyState("Ctrl","P")
    && !GetKeyState("Shift","P")

~!LButton::{
    global altStartX, altStartY
    try MouseGetPos(&altStartX, &altStartY)
    catch {
        return
    }
}

~!LButton Up::{
    global altStartX, altStartY

    try HandleSelection(altStartX, altStartY, "4", "4")
}

#HotIf

; ============================================================================
; AltGr (Ctrl+Alt) + LButton -> Gruppe 3
; ============================================================================

#HotIf GetKeyState("Ctrl","P")
    && GetKeyState("Alt","P")
    && !GetKeyState("Shift","P")

~^!LButton::{
    global altgrStartX, altgrStartY

    try MouseGetPos(&altgrStartX, &altgrStartY)
    catch
        return
}

~^!LButton Up::{
    global altgrStartX, altgrStartY
    HandleSelection(altgrStartX, altgrStartY, "3", "3")
}

#HotIf

; ============================================================================
; Ctrl + LButton -> Gruppe 2
; ============================================================================

#HotIf GetKeyState("Ctrl","P")
    && !GetKeyState("Alt","P")
    && !GetKeyState("Shift","P")

~^LButton::{
    global ctrlStartX, ctrlStartY

    try MouseGetPos(&ctrlStartX, &ctrlStartY)
    catch
        return
}

~^LButton Up::{
    global ctrlStartX, ctrlStartY

    try MouseGetPos(&curX, &curY)
    catch
        return

    dx := Abs(curX - ctrlStartX)
    dy := Abs(curY - ctrlStartY)

    if (dx >= 80 || dy >= 80) {
        Send "+2"
    }
    ; kurzer Klick macht absichtlich nichts
}

#HotIf

; ============================================================================
; Shift + Alt -> Aus Gruppe entfernen
; ============================================================================

#HotIf GetKeyState("Shift","P") && GetKeyState("LAlt","P") && !GetKeyState("Ctrl","P")

~+!LButton Up::{
    Sleep 10
    Send "{End}"
}

#HotIf