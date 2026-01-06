#Requires AutoHotkey v2.0

;; Clipboard utilities
;;   by hparcells
;; at https://github.com/hparcells/ahk-scripts/blob/master/text/send-text-preserve-clipboard.ahk
;; modified by PuntitOwO

sendTextPreserveClipboard(text) {
	savedClipboard := ClipboardAll()
	A_Clipboard := text
	Sleep(100)
	Send("^v")
	Sleep(100)
	A_Clipboard := savedClipboard
}

copyTextPreserveClipboard() {
	savedClipboard := ClipboardAll()
	A_Clipboard := ""
	Sleep(100)
	Send("^c")
	ClipWait(2)
	copiedText := A_Clipboard
	A_Clipboard := savedClipboard
	return copiedText
}
