#Requires AutoHotkey v2.0
#SingleInstance Force

; Toggle Japanese IME (あ ↔ A) with Right Alt or Hangul key
#HotIf IsJapaneseLayout()
RAlt::
vk15::Send "!``"
#HotIf

; Check if the active window uses the Japanese keyboard layout
IsJapaneseLayout() {
    hwnd := WinExist("A")
    if !hwnd
        return false

    threadId := DllCall("GetWindowThreadProcessId", "Ptr", hwnd, "Ptr", 0, "UInt")
    if !threadId
        return false

    layoutId := DllCall("GetKeyboardLayout", "UInt", threadId, "Ptr")
    return (layoutId & 0xFFFF) == 0x0411
}