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


; ------------- Baumenu - Reihe 1 ------------------------------------------

Space & q::SendBuildCombo("qq")  ; Haus
Space & w::SendBuildCombo("qw")  ; Mühle
Space & e::SendBuildCombo("qe")  ; Holzfällerlager
Space & r::SendBuildCombo("qr")  ; Steinbruch
; Space & e::SendBuildCombo("qa")  ; Koppelhof

; Space & r::SendBuildCombo("qy")  ; Turm

Space & t::SendBuildCombo("wq")  ; Schmiede
Space & z::SendBuildCombo("ww")  ; Markt
Space & u::SendBuildCombo("we")  ; TC
Space & i::SendBuildCombo("eq")  ; Kirche
Space & o::SendBuildCombo("rq")  ; Uni


; ------------- Baumenu - Reihe 2 ------------------------------------------

Space & a::SendBuildCombo("wa")  ; Werkshalle
Space & s::SendBuildCombo("ws")  ; Stall
Space & d::SendBuildCombo("qs")  ; Kaserne
Space & f::SendBuildCombo("ea")  ; Siege
Space & g::SendBuildCombo("qa")  ; Feld
Space & h::SendBuildCombo("qd")  ; Hafen

; Space & j::SendBuildCombo("qf")  ; Kornspeicher
Space & k::SendBuildCombo("wd")  ; Grassland
; Space & l::SendBuildCombo("es")  ; Pagode


; ------------- Baumenu - Reihe 3 -------------------------------------------

Space & y::SendBuildCombo("qy")  ; Turm
Space & x::SendBuildCombo("qx")  ; Palisade
Space & c::SendBuildCombo("qc")  ; Tor

Space & v::SendBuildCombo("wy")  ; 
Space & b::SendBuildCombo("wx")  ; 
Space & n::SendBuildCombo("wc")  ; 

Space & m::SendBuildCombo("ey")  ;

Space & ,::SendBuildCombo("ry")  ; Weltwunder


; ------------- Baumenu - Combo ---------------------------------------------

; Mil + Feld
Space & 1::{
    Send("qq")                 ; Mil
    KeyWait("LButton", "D")
    Send("qr")                 ; Feld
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
