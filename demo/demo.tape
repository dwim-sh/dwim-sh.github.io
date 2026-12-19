# The demo on the home page: dwim fixes the failing tests of demo/slugify.
# demo/record.sh runs this and encodes what it leaves in frames/.
Output frames/
Set Shell "bash"
Set FontFamily "JetBrains Mono"
Set FontSize 32
Set Width 1800
Set Height 1200
Set Padding 48
Set Framerate 30
Set TypingSpeed 55ms
Set WindowBar Colorful
Set WindowBarSize 72
Set Theme { "name": "dwim", "background": "#161615", "foreground": "#ecece6", "cursor": "#ecece6", "black": "#161615", "brightBlack": "#8a8a83", "red": "#ff5f57", "green": "#3ec98a", "yellow": "#febc2e", "blue": "#7aa2f7", "magenta": "#c678dd", "cyan": "#56b6c2", "white": "#ecece6", "brightRed": "#ff5f57", "brightGreen": "#3ec98a", "brightYellow": "#febc2e", "brightBlue": "#7aa2f7", "brightMagenta": "#c678dd", "brightCyan": "#56b6c2", "brightWhite": "#ffffff" }
Hide
Type "export PS1='$ '; cd ~/slugify; clear"
Enter
Sleep 500ms
Show
Sleep 600ms
Type "python3 -m unittest 2>&1 | tail -3"
Sleep 300ms
Enter
Sleep 1.8s
Type "dwim"
Sleep 300ms
Enter
Wait+Screen@20s /Ask anything/
Sleep 900ms
Type "The tests fail. Fix slugify."
Sleep 400ms
Enter
Wait+Screen@30s /Add a thought/
Wait+Screen@300s /Ask anything/
Sleep 5s
