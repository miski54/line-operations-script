#Requires AutoHotKey v2.0

; The comments in this file are for those who are interested in how this program works.
; Feel free to change the keybinds however you like in your local file.

keyComboFile := A_AppData "\line-operations-script\key-combinations.txt"
if !FileExist(keyComboFile) {
    MsgBox("Couldn't find key-combinations.txt in " A_AppData "\line-operations-script\... To fix this, check the README.md file on https://github.com/miski54/line-operations in the Setup section")
    ExitApp()
}


keyCombo := []
Loop Read, keyComboFile, "UTF-8" {
    if (A_Index < 4) {
        continue
    }
    if (A_Index > 14) {
        break
    }
    
    pos := InStr(A_LoopReadLine,  " ")
    rawPart := pos ? SubStr(A_LoopReadLine, 1, pos - 1) : A_LoopReadLine
    comboPart := Trim(rawPart, " `t`r")
    if (comboPart != "")
        keyCombo.Push(comboPart)
}


if (keyCombo.Length >= 11) {
    Hotkey(keyCombo[1], newLineDown)
    Hotkey(keyCombo[2], newLineUp)
    Hotkey(keyCombo[3], deleteLineDown)
    Hotkey(keyCombo[4], deleteLineUp)
    
    Hotkey(keyCombo[5], copyLine)
    Hotkey(keyCombo[6], cutLine)
    Hotkey(keyCombo[7], deleteLine)
    Hotkey(keyCombo[8], selectLine)

    Hotkey(keyCombo[9], homeKey)
    Hotkey(keyCombo[10], endKey)

    Hotkey(keyCombo[11], exit)
}



newLineDown(*) { ; Adds a new blank line under the current line
    Send "{End}{Enter}"
}

newLineUp(*) { ; Adds a new blank line above the current line
    Send "{Home}{Enter}{Up}"
}

deleteLineDown(*) { ; Delete the line under the current line
    Send "{Down}{Home}+{End}{Backspace}"
}

deleteLineUp(*) { ; Delete the line above the current line
    Send "{Up}{Home}+{End}{Backspace}"
}

copyLine(*) { ; Copy current line
    Send "{Home}+{End}^c{End}"
}

cutLine(*) { ; Cut current line
    Send "{Home}+{End}^x"
}

deleteLine(*) { ; Delete current line
    Send "{Home}+{End}{Backspace}"
}

selectLine(*) { ; Select whole current line
    Send "{Home}+{End}"
}


homeKey(*) { ; Press Home key
    Send "{Home}"
}

endKey(*) { ; Press End key
    Send "{End}"
}


exit(*) { ; Exit app
    ExitApp()
}