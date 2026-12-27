#Requires AutoHotkey v2.0


TC_Villiger_BuildCount := "Default"   ; 2 Vills 

#HotIf TC_Villiger_BuildCount == "Knights_Templer"
    #Include CIV\Knights_Templer\v2_GebaeudeAuswahl.ahk
#HotIf

; Default 
#HotIf TC_Villiger_BuildCount == "Default"
    #Include AOE4\v2_GebaeudeAuswahl.ahk
#HotIf

#Include CIV\Knights_Templer\v2_Header_KnightsTempler.ahk
#Include CIV\Knights_Templer\v2_Baumenu_KnightsTempler.ahk


#Include AOE4\v2_Header.ahk

#Include AOE4\v2_Chat.ahk
#Include AOE4\v2_Cheats.ahk
#Include AOE4\v2_Maus_Wheel.ahk
#Include AOE4\v2_3-Supertasten.ahk
#Include AOE4\v2_Einheitenauswahl.ahk
#Include AOE4\v2_MausGrouping.ahk






#SuspendExempt
    Numpad0::Suspend()
#SuspendExempt False


; Numpad3::ExitApp

Numpad3::{
    Run('powershell.exe -NoProfile -Command "Get-Process AutoHotkey* -ErrorAction SilentlyContinue | Stop-Process -Force"', , "Hide")
}
