# Line Operations Script

Line Operations Script is an AutoHotKey script that adds these features:
- Add a new blank line under/above the current line
- Remove a blank line under/above the current line
- Copy/Cut/Delete current line
- Select whole current line
- Select the whole left/right part of your current line from your caret (mouse cursor)
- Go to the begining/end of current line (for those who don't have the Home/End key on their keyboard)

![til](./showcase.gif)

## Why are these options useful and example
These options can be done without this script, but with this script you can be faster and more productive than before.\
For example, to add a new blank like below the current line normaly, you would have to press the <kbd>End</kbd> and <kbd>Enter</kbd> keys, but with this script, you only have to press <kbd>CTRL+Enter</kbd>, which is way faster than the normal way.

## Setup
You can setup the script on your device automatically or maunally.

### Automatically
Run the [setup.bat](setup.bat) file and you are done. You can also chose to run the script immideatelly to start using the new line options. 

### Manually
To manually setup the script on your device:
- Press <kbd>Win+R</kbd>
- Type `shell:startup` and press enter
- In the folder that poped up, put the [line-operations-script.exe](line-operations-script.exe) or [line-operations-script.ahk](line-operations-script.ahk) (if you have AutoHotKey installed)
- In your file explorer, navigate to %appdata%
- Make a new folder and name it `line-operations-script`
- Put the [key-combinations.txt](key-combinations.txt) file in the newly created folder

## All default key combinations
These are all the default key combinations built into the program:
- <kbd>Ctrl+Enter</kbd> to add a new blank line below the current line
- <kbd>Ctrl+Shift+Enter</kbd> to add a new blank line above the current line
- <kbd>Win+Enter</kbd> to remove a line below the current line
- <kbd>Win+Shift+Enter</kbd> to remove a line above the current line
- <kbd>Alt+-</kbd> to copy current line
- <kbd>Alt+.</kbd> to cut current line
- <kbd>Alt+,</kbd> to delete current line
- <kbd>Ctrl+Alt+X</kbd> Select the whole current line
- <kbd>Ctrl+Alt+D</kbd> Select the whole left part of your current line from your caret (mouse cursor)
- <kbd>Ctrl+Shift+Alt+D</kbd> Select the whole right part of your current line from your caret (mouse cursor)
- <kbd>Ctrl+Alt+A</kbd> to go to the begining of current line (press the Home key)
- <kbd>Ctrl+Shift+Alt+A</kbd> to go to the end of current line (press the End key)
- <kbd>Ctrl+Shift+Alt+Enter</kbd> Exit the script

## Change the key combinations
Open the [key-combinations.txt](key-combinations.txt) file and change them to your liking. If you don't know how certain keys are represented in AutoHotkey, you can look them up on this [website](https://www.autohotkey.com/docs/v1/KeyList.htm).
