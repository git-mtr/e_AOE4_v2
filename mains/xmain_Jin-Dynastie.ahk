#Requires AutoHotkey v2.0
#SingleInstance Force
InstallKeybdHook()
A_MenuMaskKey := "vkE8"

global TC_Villiger_BuildCount := 2         ;  Villiger kommt einfach

IsAOE4() {
    return WinActive("ahk_exe RelicCardinal.exe")
        || WinActive("ahk_exe RelicCardinal_ws.exe")

}

#HotIf IsAOE4() && TC_Villiger_BuildCount == 1
#Include CIV\Goldene_Horde\v2_GebaeudeAuswahl.ahk

#HotIf IsAOE4() && TC_Villiger_BuildCount == 2
#Include AOE4\v2_GebaeudeAuswahl.ahk

#HotIf IsAOE4()
#Include CIV\Jin\v2_Header_Jin.ahk
#Include CIV\Jin\v2_Baumenu_Jin.ahk
#Include CIV\Jin\v2_Maus_Wheel_Jin.ahk

; #Include AOE4\v2_Header.ahk
#Include AOE4\v2_Chat.ahk
#Include AOE4\v2_Cheats.ahk

#Include AOE4\v2_Maus_Wheel.ahk


#Include AOE4\v2_3-Supertasten.ahk
#Include AOE4\v2_Einheitenauswahl.ahk
#Include AOE4\v2_MausGrouping.ahk
#HotIf


; Hotkeys pausieren 
#SuspendExempt
NumpadAdd::Suspend(-1)
#SuspendExempt False



; NumpadSub::ExitApp

NumpadSub::{
    Run('powershell.exe -NoProfile -Command "Get-Process AutoHotkey* -ErrorAction SilentlyContinue | Stop-Process -Force"', , "Hide")
}
