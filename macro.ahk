myGui := Gui("+Resize", "Tower Defense Macro Manager")
myGui.BackColor := "1E1E1E" ; Dark theme background

; Add Title
myGui.SetFont("s12 Bold", "Segoe UI")
myGui.Add("Text", "x20 y15 cWhite", "TOWER DEFENSE MACRO")

; Add Start/Stop Button
myGui.SetFont("s10 Bold", "Segoe UI")
startBtn := myGui.Add("Button", "x20 y60 w140 h40", "START MACRO")
startBtn.OnEvent("Click", StartMacroClick)

; Add Status Log Box
myGui.SetFont("s9 Normal", "Consolas")
myGui.Add("Text", "x20 y120 cGray", "LOG:")
logBox := myGui.Add("Edit", "x20 y140 w260 h180 ReadOnly vLogBox", "[17:26:25] UI ready.`n[17:26:47] Waiting for game...")

myGui.Show("w400 h350")

StartBtnClick(*) {
    logBox.Value .= "`n[17:27:00] Macro started..."
    ; Put your automation or hotkey trigger loop logic here
}

#MaxThreadsPerHotkey 2
F4:: {
    MsgBox("Macro toggled via hotkey!")
}

Esc::ExitApp