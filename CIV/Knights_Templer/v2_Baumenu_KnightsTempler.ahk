#Requires AutoHotkey v2.0

; ###########################################################################
; ##############                  BAUMENU                    ################
; ###########################################################################

; + = sc01B → senden: Send "{sc01B}"
; . = sc034 → senden: Send "{sc034}"


; ------------- Konfiguration ----------------------------------------------

buildMode := false   ; Globaler Zustand für Build Mode
spaceDown := false   ; Flag, ob Space gedrückt ist


; ------------- Funktion zum Bauen -----------------------------------------

SendBuildCombo(combo) {
    global buildMode
    Send(combo)
    buildMode := true
}


; ------------- Baumenu - Reihe 1 -----------------------------------------------

space & q:: SendBuildCombo("qq")  ; Haus   
space & w:: SendBuildCombo("qw")  ; Mil
; space & e:: SendBuildCombo("qe")  ; Holz
space & r:: SendBuildCombo("qr")  ; Mine

space & t:: SendBuildCombo("wq")  ; Schmiede
space & z:: SendBuildCombo("ww")  ; Markt
space & u:: SendBuildCombo("we")  ; TC

space & i:: SendBuildCombo("eq")  ; Kirche
space & o:: SendBuildCombo("rq")  ; Uni


; ------------- Baumenu - Reihe 2 -----------------------------------------------

space & a:: SendBuildCombo("wa")  ; Archer
space & s:: SendBuildCombo("ws")  ; Stall
space & d:: SendBuildCombo("qs")  ; Kaserne
space & f:: SendBuildCombo("ea")  ; Siege
space & g:: SendBuildCombo("qa")  ; Feld
space & h:: SendBuildCombo("qd")  ; Hafen
space & j:: SendBuildCombo("wd")  ; Festung

; ------------- Baumenu - Reihe 3 -----------------------------------------------

space & y:: SendBuildCombo("qy")  ; Turm
space & x:: SendBuildCombo("qx")  ; Palisade
space & c:: SendBuildCombo("qc")  ; Tor

space & v:: SendBuildCombo("wy")  ; Steinturm
space & b:: SendBuildCombo("wx")  ; Steinmauer
space & n:: SendBuildCombo("wc")  ; Steintor

; space & m:: SendBuildCombo("ey")  ; Keep
space & ,:: SendBuildCombo("ry")  ; Weltwunder


; ------------- Baumenu - Combo ---------------------------------------------

; Mil + Feld
Space & 1::{
    Send("qw")                 ; Mil
    KeyWait("LButton", "D")
    Send("qa")                 ; Feld
}


; ---------------------------------------------------------------------------
; ---------- Space ----------------------------------------------------------
; ---------------------------------------------------------------------------

$*Space::{
    global spaceDown, buildMode

    if (!spaceDown) {
        spaceDown := true
        if (buildMode) {
            Send("{Esc}{Esc}")
            buildMode := false
        } else {
            Send("{Space}")
        }
    }
    KeyWait("Space")
}

Space Up::{
    global spaceDown
    spaceDown := false
}

