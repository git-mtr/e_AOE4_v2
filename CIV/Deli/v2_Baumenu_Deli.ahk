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
Space & e::SendBuildCombo("qe")  ; Holzlager
Space & r::SendBuildCombo("qr")  ; Steinlager
; Space & y::SendBuildCombo("qy")  ; Turm

Space & t::SendBuildCombo("wq")  ; Schmiede
Space & z::SendBuildCombo("ww")  ; Markt
Space & u::SendBuildCombo("we")  ; TC

; Space & i::SendBuildCombo("eq")  ; Kirche
Space & i::{
    SendBuildCombo("qf")
    SendEvent "!a"            ; Kammera gesetzt für Shift+a
}

Space & o::SendBuildCombo("rq")  ; Uni


; ------------- Baumenu - Reihe 2 ------------------------------------------

Space & a::SendBuildCombo("wa")  ; Archer
Space & s::SendBuildCombo("ws")  ; Stall
Space & d::SendBuildCombo("qs")  ; Kaserne
Space & v::SendBuildCombo("qf")  ; Kirche
Space & f::SendBuildCombo("ea")  ; Siege
Space & g::SendBuildCombo("qa")  ; Feld
Space & h::SendBuildCombo("qd")  ; Hafen


; ------------- Baumenu - Reihe 3 -------------------------------------------

Space & y::SendBuildCombo("qy")  ; Turm
Space & x::SendBuildCombo("qx")  ; Palisade
Space & c::SendBuildCombo("qc")  ; Tor
Space & b::SendBuildCombo("wy")  ; Turm
Space & n::SendBuildCombo("wx")  ; Wall
Space & m::SendBuildCombo("wc")  ; Tor
Space & ,::SendBuildCombo("ey")  ; Keep
Space & .::SendBuildCombo(",w")  ; Weltwunder


; ------------- Baumenu - Combo ---------------------------------------------

; 
Space & 1::{
    Send("qf")                 ; Kirche
    KeyWait("LButton", "D")
    KeyWait("LButton")         ; Loslassen abwarten

    Send("qq")                 ; Haus
    KeyWait("LButton", "D")
    KeyWait("LButton")         ; Loslassen abwarten

    Send("qw")                 ; sammeln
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
