# One of the possible spots (below, mid-block): it must hold the block they had in hand (main or offhand), with nothing
# below, and not be a hanging one
execute if entity @e[type=minecraft:marker,tag=daisukes.falling_cand,distance=..0.1] run return 0
execute unless block ~ ~-1 ~ #minecraft:replaceable run return 0
execute if function daisukes:modifiers/falling_blocks/exempt run return 0
execute store result score #is daisukes.falling run function daisukes:modifiers/falling_blocks/is with storage daisukes:falling main
execute if score #is daisukes.falling matches 0 store result score #is daisukes.falling run function daisukes:modifiers/falling_blocks/is with storage daisukes:falling off
execute if score #is daisukes.falling matches 0 run return 0
summon minecraft:marker ~ ~ ~ {Tags: ["daisukes.falling_cand"]}
scoreboard players add #n daisukes.falling 1
