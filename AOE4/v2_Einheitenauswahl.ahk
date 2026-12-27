#Requires AutoHotkey v2.0

; ###########################################################################
; ##############             EINHEITENAUSWAHL                ################
; ###########################################################################

; ------ Späher + Fokus -----------------------------------------------------
~1::{
    ; AHK v1: if !(Ctrl && Alt)
    if !(GetKeyState("Ctrl","P") && GetKeyState("Alt","P")) {
        Send "{#}"  ; Fokus
    }
}

; ------ Auswahl Prelat + Fokus ---------------------------------------------
~v::{
    if !GetKeyState("Space","P") {
        Send "{#}"  ; Fokus
    }
}

; ------ Auswahl Prelat + Fokus ---------------------------------------------
~n::{
    if !GetKeyState("Space","P") {
        Send "{#}"  ; Fokus
    }
}




; ------ Angriff | Gruppe 1,2,3 -------------------------------------------


~5::{
    Send "{<}"       
    KeyWait "LButton", "D"
}


~6::{
    Send "{<}"       
    KeyWait "LButton", "D"
}


~7::{
    Send "{<}"          
    KeyWait "LButton", "D"
}


; ############ Auswahl Millitär ##############################################

; ------ Alle Militärs -------------------------------------------------------

; Alt + q
~!q::{
    Sleep 30
    Send "{<}"              ; Alle Militärs
    KeyWait "LButton", "D"  ; warten bis LButton gedrückt
}

; AltGr + q
~<^>!q::{
    Send "{<}"              ; Alle Militärs
    KeyWait "LButton", "D"
}

; ------ Angriff | Militärs - Alle -------------------------------------------

; AltGr + a
~<^>!a::{
    Send "{<}"              ; Archer Angriff
    KeyWait "LButton", "D"
}

; AltGr + s
~<^>!s::{
    Send "{<}"              ; Kavalerie Angriff
    KeyWait "LButton", "D"
}

; AltGr + d
~<^>!d::{
    Send "{<}"              ; Infantrie Angriff
    KeyWait "LButton", "D"
}

; AltGr + f
~<^>!f::{
    Send "{<}"              ; Siege Angriff
    KeyWait "LButton", "D"
}

; ------ Angriff | Militärs - Bildschirm --------------------------------------

~a::{
    Send "{<}"              ; Archer Angriff
    KeyWait "LButton", "D"
}

~s::{
    Send "{<}"              ; Kavalerie Angriff
    KeyWait "LButton", "D"
}

~d::{
    Send "{<}"              ; Infantrie Angriff
    KeyWait "LButton", "D"
}

~f::{
    Send "{<}"              ; Siege Angriff
    KeyWait "LButton", "D"
}
