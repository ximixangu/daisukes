# As each player. Same system as thunderstruck, item_drop and cursed_potato:
# every tick adds a random value (here 1..3, 2 on average) and at #interval a skeleton is due
execute store result score @s daisukes.bone_voyage_add run random value 1..3
scoreboard players operation @s daisukes.bone_voyage += @s daisukes.bone_voyage_add

execute if score @s daisukes.bone_voyage >= #interval daisukes.bone_voyage at @s run function daisukes:modifiers/bone_voyage/try
