# Start in the main menu: closes the menu and starts the challenge (or resumes it after debug/stop)

# Finished (victory or defeat): offer a new game instead
scoreboard players set #finished daisukes.math 0
execute if score #victory daisukes.engine matches 1 run scoreboard players set #finished daisukes.math 1
execute if score #defeat daisukes.engine matches 1 run scoreboard players set #finished daisukes.math 1
execute if score #finished daisukes.math matches 1 run dialog show @s daisukes:new_game
execute if score #finished daisukes.math matches 1 run return 0

# Already running: tell only this player
execute if score #engine_active daisukes.engine matches 1 run dialog clear @s
execute if score #engine_active daisukes.engine matches 1 run tellraw @s ["", {text: "» ", color: "dark_red", bold: true}, {text: "The challenge is already running", color: "gray"}]
execute if score #engine_active daisukes.engine matches 1 run return 0

# No modifier enabled: show the list, which says so in red
function daisukes:settings/count_enabled
scoreboard players set #page daisukes.math 1
execute if score #enabled daisukes.math matches 0 run function daisukes:menu/modifiers/show
execute if score #enabled daisukes.math matches 0 run return 0

dialog clear @s
function daisukes:start
