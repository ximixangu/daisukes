# As the player: #gm, their game mode (0 survival, 1 adventure, 2 creative)
scoreboard players set #gm daisukes.slimey 0
execute if entity @s[gamemode=adventure] run scoreboard players set #gm daisukes.slimey 1
execute if entity @s[gamemode=creative] run scoreboard players set #gm daisukes.slimey 2
