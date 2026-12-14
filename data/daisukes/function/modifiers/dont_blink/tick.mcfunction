scoreboard players add #now daisukes.heart 1
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator] at @s run function daisukes:modifiers/dont_blink/player
# Each creaking: its hitbox follows it and, if it was hit, it shakes
execute as @e[type=minecraft:creaking,tag=daisukes.heart_creaking] at @s run function daisukes:modifiers/dont_blink/body
scoreboard players add #sec daisukes.heart 1
execute if score #sec daisukes.heart matches 20.. run function daisukes:modifiers/dont_blink/second
