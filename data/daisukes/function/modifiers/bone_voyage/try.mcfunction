# As the player and at their position. Tries to spawn a skeleton near them (any dimension)
scoreboard players set @s daisukes.bone_voyage 0

# If there are enough around already, no more
execute store result score #near daisukes.bone_voyage if entity @e[type=minecraft:skeleton,tag=daisukes.voyage_skeleton,distance=..48]
execute unless score #near daisukes.bone_voyage < #max daisukes.bone_voyage run return 0

# Up to 6 tries to find a valid spot (many fail in caves or the Nether)
scoreboard players set #tries daisukes.bone_voyage 6
scoreboard players set #spawned daisukes.bone_voyage 0
function daisukes:modifiers/bone_voyage/attempt
