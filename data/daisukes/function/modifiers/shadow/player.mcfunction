# As a player. Each player has a number, and their shadow carries the same
execute unless score @s daisukes.shadow matches 1.. store result score @s daisukes.shadow run scoreboard players add #ids daisukes.shadow 1
scoreboard players operation #me daisukes.shadow = @s daisukes.shadow

# Looks for their shadow nearby; if it's not there, it appears
scoreboard players set #found daisukes.shadow 0
execute as @e[type=mannequin,tag=daisukes.shadow,distance=..12] if score @s daisukes.shadow = #me daisukes.shadow run function daisukes:modifiers/shadow/claim
execute if score #found daisukes.shadow matches 0 run function daisukes:modifiers/shadow/spawn
