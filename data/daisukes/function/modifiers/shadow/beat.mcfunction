scoreboard players set #tick daisukes.shadow 0
scoreboard players add #beat daisukes.shadow 1
execute if score #beat daisukes.shadow matches 16.. run scoreboard players set #beat daisukes.shadow 0

# The shadows dance: they crouch on every beat
execute as @e[type=mannequin,tag=daisukes.shadow] run data merge entity @s {pose: "crouching"}

# The song (notes, jumps and strikes)
function daisukes:modifiers/shadow/song

# Where each player is now, to know how much they move each beat (aim uses it to guess where they'll be)
execute as @e[type=player,gamemode=!spectator] store result score @s daisukes.shadow_x run data get entity @s Pos[0] 10
execute as @e[type=player,gamemode=!spectator] store result score @s daisukes.shadow_z run data get entity @s Pos[2] 10
