# Players who just joined (first time or returning)
execute as @a unless score @s daisukes.left matches 0 run function daisukes:core/player_join

# Nothing advances with nobody online: neither the game time nor the modifier changes
# (if the server doesn't pause itself, there would be 10 changes in a row on return)
execute unless entity @a run return 0

# Menu clicks (/trigger daisukes.menu, menu/handle). Any player, no cheats or op
execute as @a[scores={daisukes.menu=1..}] run function daisukes:menu/handle
scoreboard players set @a[scores={daisukes.menu=..-1}] daisukes.menu 0
scoreboard players enable @a daisukes.menu

# Not started: everyone frozen until someone presses Start (core/lobby)
function daisukes:core/lobby

# Not started: welcome message 2 s after loading, once someone is online (core/load, core/welcome)
execute if score #welcome daisukes.timer matches 1 run function daisukes:core/welcome
# Same moment after a Fahare reset: the new worlds are there now, with the default game rules (core/game_rules)
execute if score #welcome daisukes.timer matches 1 run function daisukes:core/game_rules
execute if score #welcome daisukes.timer matches 1.. run scoreboard players remove #welcome daisukes.timer 1

execute if score #engine_active daisukes.engine matches 1 run function daisukes:engine/tick

# Server with Fahare: someone in the limbo means a new world is being made -> new game, not started (core/world_reset).
# After engine/tick so the death that caused the reset still shows YOU DIED.
# Without Fahare the dimension doesn't exist and the check is always false
execute as @a at @s if dimension fahare:limbo run function daisukes:core/world_reset

# Deaths only count while the challenge runs (engine/tick): reset every tick after the check
scoreboard players reset * daisukes.deaths

# Every second: clean up what inactive modifiers left behind (core/leftovers)
scoreboard players add #leftovers daisukes.timer 1
execute if score #leftovers daisukes.timer matches 20.. run function daisukes:core/leftovers
