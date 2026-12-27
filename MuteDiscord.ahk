#Requires AutoHotkey v1.1.33+
#SingleInstance Ignore
WinWaitActive, ahk_exe Discord.exe
hwnd := WinActive("ahk_exe Discord.exe")
if (!hwnd)
    ExitApp
RunWait, "%A_WinDir%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -NonInteractive -File "%A_ScriptDir%\MuteDiscord.ps1" -WindowHandle %hwnd%,, Hide UseErrorLevel
if (ErrorLevel != 0 || ErrorLevel = "ERROR")
    MsgBox, 48, MuteDiscord, Could not confirm mute. Check the microphone in Discord.
ExitApp
