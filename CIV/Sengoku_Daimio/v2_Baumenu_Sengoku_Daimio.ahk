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

Space & q::SendBuildCombo("qq")  ; Ha<us<
Space & w::SendBuildCombo("qw")  ; Mazuri
Space & e::SendBuildCombo("qa")  ; Koppelhof

Space & r::SendBuildCombo("qe")  ; Holzfällerlager

Space & t::SendBuildCombo("qr")  ; Schmiede
; Space & z::SendBuildCombo("ww")  ; Markt gibt es nicht
Space & u::SendBuildCombo("we")  ; TC
Space & i::SendBuildCombo("eq")  ; Kirche
Space & o::SendBuildCombo("rq")  ; Uni

Space & p::SendBuildCombo("wr")  ; Hoyo-Clan Daimio

; ------------- Baumenu - Reihe 2 ------------------------------------------

Space & a::SendBuildCombo("wa")  ; Archer
Space & s::SendBuildCombo("qf")  ; Stall
Space & d::SendBuildCombo("qs")  ; Kaserne
Space & f::SendBuildCombo("ea")  ; Siege
Space & g::SendBuildCombo("qa")  ; Koppelhof
Space & h::SendBuildCombo("qd")  ; Hafen


; ------------- Baumenu - Reihe 3 -------------------------------------------

Space & y::SendBuildCombo("qy")  ; Turm
Space & x::SendBuildCombo("qx")  ; Palisade
Space & c::SendBuildCombo("qc")  ; Tor
Space & v::SendBuildCombo("qv")  ; Goldenes Zelt

Space & ,::SendBuildCombo("ry")  ; Weltwunder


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
