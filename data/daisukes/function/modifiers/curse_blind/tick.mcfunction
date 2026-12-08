# Every other tick (#clock 0): ground items
scoreboard players add #clock daisukes.cb 1
execute if score #clock daisukes.cb matches 2.. run scoreboard players set #clock daisukes.cb 0

# Every player's inventory (not spectators)
execute as @a[gamemode=!spectator] run function daisukes:modifiers/curse_blind/player

# Ground items within #ground blocks of a player, before they're picked up
execute if score #clock daisukes.cb matches 0 if score #ground daisukes.cb matches 1.. as @a[gamemode=!spectator] at @s run function daisukes:modifiers/curse_blind/ground with storage daisukes:curse_blind config
