#Requires AutoHotkey v2.0

; GLHF
F12::{
    oldMode := A_SendMode
    oldKD   := A_KeyDelay
    oldKDur := A_KeyDuration

    SendMode "Event"
    SetKeyDelay 150, oldKDur

    SendEvent "{Enter}"
    Sleep 150
    SendEvent "{/}3{Enter}"

    SetKeyDelay oldKD, oldKDur
    SendMode oldMode
}

+F12::{
    oldMode := A_SendMode
    oldKD   := A_KeyDelay
    oldKDur := A_KeyDuration

    SendMode "Event"
    SetKeyDelay 80, oldKDur

    SendEvent "Do stupid people enjoy their own stupidity? And do you know that incompetent people tend to greatly overestimate their own abilities?{ENTER}"
 
    SetKeyDelay oldKD, oldKDur
    SendMode oldMode
}