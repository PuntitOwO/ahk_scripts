#Requires AutoHotkey v2.0

#include "utils\clipboard.ahk"

#HotIf WinActive("ahk_exe Discord.exe")
$^!k::^k
$^k::{
    url := A_Clipboard
    copiedText := copyTextPreserveClipboard()
    sendTextPreserveClipboard("[" . copiedText . "](" . url . ")")
}

$^m::^+m
$^+m::{
    copiedText := copyTextPreserveClipboard()
    sendTextPreserveClipboard("``" . copiedText . "``")
}
$^+.::{
    copiedText := copyTextPreserveClipboard()
    sendTextPreserveClipboard("`n> " . copiedText . "`n")
}