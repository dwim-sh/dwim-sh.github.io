# The welcome of the first run, for the guide: this machine, the cloud
# with its providers listed, and your own server. demo/welcome.sh runs
# this, with a new home directory in place of @HOME@, and puts the window
# bar on what it leaves in shots/.
#
# Enter is never pressed on a place: on this machine it would start the
# download, and on OpenRouter open the browser.
Output shots/welcome.gif
Set Shell "bash"
Set FontFamily "JetBrains Mono"
Set FontSize 32
Set Width 1800
Set Height 1128
Set Padding 48
Set Framerate 30
Set Theme { "name": "dwim", "background": "#161615", "foreground": "#ecece6", "cursor": "#ecece6", "black": "#161615", "brightBlack": "#8a8a83", "red": "#ff5f57", "green": "#3ec98a", "yellow": "#febc2e", "blue": "#7aa2f7", "magenta": "#c678dd", "cyan": "#56b6c2", "white": "#ecece6", "brightRed": "#ff5f57", "brightGreen": "#3ec98a", "brightYellow": "#febc2e", "brightBlue": "#7aa2f7", "brightMagenta": "#c678dd", "brightCyan": "#56b6c2", "brightWhite": "#ffffff" }
Hide
Type "export HOME=@HOME@ COLORTERM=truecolor; unset XDG_CONFIG_HOME XDG_CACHE_HOME XDG_STATE_HOME XDG_DATA_HOME OPENROUTER_API_KEY AI_GATEWAY_API_KEY CEREBRAS_API_KEY HF_HOME HF_HUB_CACHE; cd; clear; dwim"
Enter
Show
Wait+Screen@20s /This machine/
Sleep 4s
Screenshot shots/welcome.png
Sleep 300ms
Right
Sleep 500ms
Down
Sleep 500ms
Down
Sleep 1s
Screenshot shots/welcome-cloud.png
Sleep 300ms
Escape
Sleep 500ms
Right
Sleep 1s
Screenshot shots/welcome-server.png
Sleep 300ms
Escape
Sleep 500ms
Ctrl+D
Sleep 500ms
