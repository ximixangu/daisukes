# As the marker placed at the player's feet at the click
data remove storage daisukes:falling main
data remove storage daisukes:falling off
data modify storage daisukes:falling main set from entity @s data.main
data modify storage daisukes:falling off set from entity @s data.off
scoreboard players operation #me daisukes.falling = @s daisukes.falling
tag @s add daisukes.falling_cur
execute as @e[type=minecraft:player] if score @s daisukes.falling = #me daisukes.falling run tag @s add daisukes.falling_who
scoreboard players set #ok daisukes.falling 0
scoreboard players set #tie daisukes.falling 0
# 1) Where it is: of the possible spots, the ones that match (almost always just one). If only one, that's it
scoreboard players set #n daisukes.falling 0
execute if data storage daisukes:falling w run function daisukes:modifiers/falling_blocks/cands with storage daisukes:falling w
execute if score #n daisukes.falling matches 1 as @e[type=minecraft:marker,tag=daisukes.falling_cand,distance=..12] at @s run function daisukes:modifiers/falling_blocks/found
# 2) If more than one matches: the one seen with the current look or, failing that, with the click's (only among them).
# If none, none
execute if score #n daisukes.falling matches 2.. run scoreboard players set #tie daisukes.falling 1
execute if score #n daisukes.falling matches 2.. run function daisukes:modifiers/falling_blocks/tie
# 3) If it's unknown where it is (two placed at once...): the same, with any block (it only falls if it's the type in hand)
execute unless data storage daisukes:falling w run function daisukes:modifiers/falling_blocks/tie
kill @e[type=minecraft:marker,tag=daisukes.falling_cand]
tag @a[tag=daisukes.falling_who] remove daisukes.falling_who
kill @s
