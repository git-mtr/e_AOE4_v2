#Requires AutoHotkey v2.0

; ##############################################################################
; ######## Tab Capslock ########################################################
; ##############################################################################

; --- TAB :: Das goldene Zelt (2x Numpad6)  -----------------------------------

#InputLevel 1
Tab::
{
    SendInput "{Numpad6}{Numpad6}"  ; Doom of Faith
    SendInput "{q 2}"               ; 2x ScholarBuild
}
#InputLevel 0