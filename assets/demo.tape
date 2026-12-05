# Reproducible terminal demo for learn-by-building (render with: vhs assets/demo.tape)
Output assets/demo.gif

Set Shell "bash"
Set FontFamily "JetBrains Mono, Cascadia Mono, Consolas, monospace"
Set FontSize 16
Set Width 920
Set Height 460
Set Padding 24
Set LineHeight 1.25
Set WindowBar Colorful
Set TypingSpeed 40ms
Set Theme { "name": "GitHub Dark", "black": "#484f58", "red": "#ff7b72", "green": "#3fb950", "yellow": "#d29922", "blue": "#58a6ff", "magenta": "#bc8cff", "cyan": "#22d3ee", "white": "#b1bac4", "brightBlack": "#6e7681", "brightRed": "#ffa198", "brightGreen": "#56d364", "brightYellow": "#e3b341", "brightBlue": "#79c0ff", "brightMagenta": "#d2a8ff", "brightCyan": "#56d4dd", "brightWhite": "#f0f6fc", "background": "#0D1117", "foreground": "#E6EDF3", "selection": "#264F78", "cursor": "#22D3EE" }

Hide
Set TypingSpeed 0ms
Type 'clear && bash -c "printf \"\033[1;36mpi\033[0m \033[2m· learn-by-building (guided) · read-only\033[0m\n\n\"; printf \"\033[1;37m> \033[0m\"; read -r _; sleep 0.3; printf \"\n\033[1;32mMentor:\033[0m Not scaffolding 4 files yet—let\047s get the contract right first.\nRight after connecting, how does the host LLM actually discover what\ntools your server offers?\n\n\"; printf \"\033[1;37m> \033[0m\"; read -r _; sleep 0.3; printf \"\n\033[1;32mMentor:\033[0m Spot on (\033[36mtools/list\033[0m). In that schema, which single field\ndecides \033[1mwhen\033[0m the model chooses your tool over another?\n\"; sleep 4"'
Enter
Sleep 300ms
Set TypingSpeed 40ms
Show

Sleep 500ms
Type "/skill:learn-by-building Build an MCP server for my local notes."
Sleep 350ms
Enter

Sleep 2.5s
Type "It asks the server for a list of tools and their schemas?"
Sleep 350ms
Enter

Sleep 3.5s
