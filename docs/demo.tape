# Demo de ani-neko: vhs docs/demo.tape  (https://github.com/charmbracelet/vhs)
Output docs/demo.gif

Set Shell "bash"
Set FontSize 20
Set Width 1200
Set Height 640
Set Padding 24
Set Theme "Catppuccin Mocha"
Set WindowBar Colorful
Set BorderRadius 10
Set Margin 24
Set MarginFill "#1e1e2e"
Set TypingSpeed 70ms

Hide
Type "export ANI_NEKO_PLAYER=true"
Enter
Type "clear"
Enter
Show

Sleep 600ms
Type "ani-neko"
Sleep 400ms
Enter
Wait+Screen@20s /Buscar anime/
Sleep 500ms
Type "frieren"
Sleep 500ms
Enter
Wait+Screen@30s /Elige anime/
Sleep 1.2s
Down
Sleep 700ms
Enter
Wait+Screen@30s /Elige episodio/
Sleep 1s
Down
Sleep 350ms
Down
Sleep 350ms
Down
Sleep 700ms
Enter
Wait+Screen@40s /Reproduciendo episodio/
Sleep 2.5s
