# Each player builds up (3 per tick on average); at 300 (about 5 s) a Hot Potato appears
execute as @e[type=minecraft:player,gamemode=!spectator] run function daisukes:modifiers/cursed_potato/charge

# Whoever carries one (inventory, offhand or cursor) burns and screams twice a second
scoreboard players add #scream daisukes.potato 1
execute if score #scream daisukes.potato matches 10.. run scoreboard players set #scream daisukes.potato 0
execute as @a[gamemode=!spectator] at @s if function daisukes:modifiers/cursed_potato/has_potato run function daisukes:modifiers/cursed_potato/burn
