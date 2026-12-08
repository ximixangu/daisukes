# Welcome message while the challenge hasn't started, with the menu link. Scheduled by core/load (world open, /reload,
# new game) and shown by core/tick 2 s after someone is online. Skipped if it started in the meantime
execute if score #engine_active daisukes.engine matches 1 run return 0
execute unless score #elapsed daisukes.engine matches ..0 run return 0

tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {text: "Daisuke's Challenge", color: "red", bold: true}, {text: ": defeat the Ender Dragon while random modifiers change the rules.", color: "gray"}]
tellraw @a ["", {text: "   "}, {text: "[Open the menu]", color: "gold", click_event: {action: "show_dialog", dialog: "daisukes:menu"}, hover_event: {action: "show_text", value: "Settings, modifiers and Start"}}, {text: " to set it up and start. Also on ", color: "gray"}, {keybind: "key.quickActions", color: "white"}, {text: " or in the pause menu.", color: "gray"}]
