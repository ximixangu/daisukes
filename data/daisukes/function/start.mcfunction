# Starts the challenge (Start in the menu, menu/start). In a new world, after a new game or when Fahare makes a new
# world it never starts by itself: it needs Start (or this command, or /function daisukes:reset, which also makes a
# new game)
# /function daisukes:start

# Already won (dragon dead): needs a new game
execute if score #victory daisukes.engine matches 1 run tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {text: "Challenge already completed. ", color: "gray"}, {text: "[New game]", color: "gold", click_event: {action: "show_dialog", dialog: "daisukes:new_game"}, hover_event: {action: "show_text", value: "Start again from zero"}}]
execute if score #victory daisukes.engine matches 1 run return 0

# Lost (someone died): needs a new game too
execute if score #defeat daisukes.engine matches 1 run tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {text: "Challenge failed. ", color: "gray"}, {text: "[New game]", color: "gold", click_event: {action: "show_dialog", dialog: "daisukes:new_game"}, hover_event: {action: "show_text", value: "Start again from zero"}}]
execute if score #defeat daisukes.engine matches 1 run return 0

# Already running: nothing to do
execute if score #engine_active daisukes.engine matches 1 run tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {text: "The challenge is already running", color: "gray"}]
execute if score #engine_active daisukes.engine matches 1 run return 0

# No modifier enabled in the menu: can't start (menu/modifiers)
function daisukes:settings/count_enabled
execute if score #enabled daisukes.math matches 0 run tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {text: "No modifiers enabled. ", color: "gray"}, {text: "[Choose modifiers]", color: "gold", click_event: {action: "run_command", command: "/trigger daisukes.menu set 3"}, hover_event: {action: "show_text", value: "Open the list of modifiers"}}]
execute if score #enabled daisukes.math matches 0 run return 0

# First time in this game (no time played yet): intro with the Challenge Mode title
execute if score #elapsed daisukes.engine matches ..0 run function daisukes:engine/begin

# Stopped mid-game with debug/stop: carries on without the title, same modifiers and same time to the next change
execute if score #elapsed daisukes.engine matches 1.. run tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {text: "Daisuke's Challenge resumed", color: "gray"}]
execute if score #elapsed daisukes.engine matches 1.. run function daisukes:engine/restore
execute if score #elapsed daisukes.engine matches 1.. run function daisukes:engine/resume
