# Not started yet (new world, new game, or Fahare just made a new world): nobody can move or touch anything until
# someone presses Start (core/freeze), and the action bar says how to open the menu. Creative and spectator players
# are left alone. Once it starts (or if the game is over), everyone is released (core/unfreeze). Called by core/tick
scoreboard players set #lobby daisukes.math 0
execute unless score #engine_active daisukes.engine matches 1 if score #elapsed daisukes.engine matches ..0 unless score #victory daisukes.engine matches 1 unless score #defeat daisukes.engine matches 1 run scoreboard players set #lobby daisukes.math 1

execute if score #lobby daisukes.math matches 1 as @a[tag=!daisukes.frozen,gamemode=!creative,gamemode=!spectator] run function daisukes:core/freeze
execute if score #lobby daisukes.math matches 1 as @a[tag=daisukes.frozen,gamemode=!survival,gamemode=!adventure] run function daisukes:core/unfreeze
execute if score #lobby daisukes.math matches 0 as @a[tag=daisukes.frozen] run function daisukes:core/unfreeze

# Reminder every 2 s: each player's quick actions key (G by default) or the pause menu
execute if score #lobby daisukes.math matches 0 run return 0
scoreboard players add #lobby_hint daisukes.timer 1
execute if score #lobby_hint daisukes.timer matches 40.. run scoreboard players set #lobby_hint daisukes.timer 0
execute if score #lobby_hint daisukes.timer matches 1 run title @a actionbar ["", {text: "Waiting for Start", color: "gray"}, {text: "  ·  ", color: "dark_gray"}, {text: "Menu: ", color: "gray"}, {keybind: "key.quickActions", color: "gold"}, {text: " or the pause menu", color: "gray"}]
