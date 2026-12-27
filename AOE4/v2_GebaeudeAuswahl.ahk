#Requires AutoHotkey v2.0

; ###########################################################################
; ##############              GEBAUDEAUSWAHL                 ################
; ###########################################################################

; ---------------------------------------------------------------------------
; ---------- Fokus auf das TC und  Ausbildung Villager ----------------------
; ---------------------------------------------------------------------------
; Zirkumflex (^) ; SC029 = Zirkumflex / ^ (DE-Layout)



~SC029::{
    if !GetKeyState("Space", "P") {
        Send("{sc01B}")        ; + select TC
        Send("{sc01B}")        ; + build Villager
        Send("{sc01B}")        ; + build Villager
        Send("{sc02B}")        ; # Focus TC
    }
}



; ------ Einzelnd Hafen ---------------------------------------------

~h::{
     Send "{#}"  ; Focus auf Hafen
}



