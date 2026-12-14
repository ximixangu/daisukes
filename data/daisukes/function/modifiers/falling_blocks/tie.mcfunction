# Ray with the current look and, if nothing fell, with the click's (#tie 1: only one of the possible spots)
scoreboard players set #step daisukes.falling 0
execute as @a[tag=daisukes.falling_who,limit=1] at @s anchored eyes positioned ^ ^ ^ run function daisukes:modifiers/falling_blocks/ray
execute if score #ok daisukes.falling matches 1 run return 0
scoreboard players set #step daisukes.falling 0
execute as @a[tag=daisukes.falling_who,limit=1] at @e[type=minecraft:marker,tag=daisukes.falling_cur,limit=1] rotated as @e[type=minecraft:marker,tag=daisukes.falling_cur,limit=1] anchored eyes positioned ^ ^ ^ run function daisukes:modifiers/falling_blocks/ray
