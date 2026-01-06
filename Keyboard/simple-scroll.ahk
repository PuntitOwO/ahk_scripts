#Requires AutoHotkey v2.0

Persistent(true)
A_HotkeyInterval := 0

#HotIf GetKeyState("ScrollLock", "T")
$Volume_Up::WheelUp
$Volume_Down::WheelDown
