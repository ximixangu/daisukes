# For every non-spectator player, new charges until they have #cap nearby (fill_player)
scoreboard players set #fill daisukes.bspot 0
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/blind_spot/fill_player
