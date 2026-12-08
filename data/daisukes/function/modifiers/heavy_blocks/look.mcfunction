# As the marker placed at the player's feet at the click
data remove storage daisukes:heavy main
data remove storage daisukes:heavy off
data modify storage daisukes:heavy main set from entity @s data.main
data modify storage daisukes:heavy off set from entity @s data.off
scoreboard players operation #me daisukes.heavy = @s daisukes.heavy
tag @s add daisukes.heavy_cur
execute as @e[type=minecraft:player] if score @s daisukes.heavy = #me daisukes.heavy run tag @s add daisukes.heavy_who
scoreboard players set #ok daisukes.heavy 0
scoreboard players set #tie daisukes.heavy 0
# 1) Where it is: of the possible spots, the ones that match (almost always just one). If only one, that's it
scoreboard players set #n daisukes.heavy 0
execute if data storage daisukes:heavy w run function daisukes:modifiers/heavy_blocks/cands with storage daisukes:heavy w
execute if score #n daisukes.heavy matches 1 as @e[type=minecraft:marker,tag=daisukes.heavy_cand,distance=..12] at @s run function daisukes:modifiers/heavy_blocks/found
# 2) If more than one matches: the one seen with the current look or, failing that, with the click's (only among them).
# If none, none
execute if score #n daisukes.heavy matches 2.. run scoreboard players set #tie daisukes.heavy 1
execute if score #n daisukes.heavy matches 2.. run function daisukes:modifiers/heavy_blocks/tie
# 3) If it's unknown where it is (two placed at once...): the same, with any block (it only falls if it's the type in hand)
execute unless data storage daisukes:heavy w run function daisukes:modifiers/heavy_blocks/tie
kill @e[type=minecraft:marker,tag=daisukes.heavy_cand]
tag @a[tag=daisukes.heavy_who] remove daisukes.heavy_who
kill @s
