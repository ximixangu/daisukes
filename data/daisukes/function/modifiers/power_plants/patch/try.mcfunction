# As a player, where they are: their patch of sprouts is due. The next one, #gap_min to #gap_max ticks from now
execute store result score #r daisukes.plant run random value 0..1000000
scoreboard players operation #r daisukes.plant %= #gap_span daisukes.plant
scoreboard players operation @s daisukes.plant = #gap_min daisukes.plant
scoreboard players operation @s daisukes.plant += #r daisukes.plant

# On peaceful nothing comes up (and creepers don't live there)
execute if score #diff daisukes.plant matches 0 run return 0

# How many: #patch, one more every #grow patches, #patch_max at most. And only those that fit: rooted sprouts and
# the whole garden within 48 blocks, below the caps
scoreboard players operation #left daisukes.plant = @s daisukes.plant_n
scoreboard players operation #left daisukes.plant /= #grow daisukes.plant
scoreboard players operation #left daisukes.plant += #patch daisukes.plant
scoreboard players operation #left daisukes.plant < #patch_max daisukes.plant
execute store result score #n daisukes.plant if entity @e[type=minecraft:creeper,tag=daisukes.plant_root,distance=..48]
scoreboard players operation #room daisukes.plant = #roots_max daisukes.plant
scoreboard players operation #room daisukes.plant -= #n daisukes.plant
scoreboard players operation #left daisukes.plant < #room daisukes.plant
execute store result score #n daisukes.plant if entity @e[type=minecraft:creeper,tag=daisukes.plant,distance=..48]
scoreboard players operation #room daisukes.plant = #garden_max daisukes.plant
scoreboard players operation #room daisukes.plant -= #n daisukes.plant
scoreboard players operation #left daisukes.plant < #room daisukes.plant
execute if score #left daisukes.plant matches ..0 run return 0

# Where: rays from the eyes (patch/aim) until a spot is found. If there's none anywhere, nothing this time
scoreboard players set #found daisukes.plant 0
scoreboard players set #tries daisukes.plant 0
function daisukes:modifiers/power_plants/patch/aim
execute if score #found daisukes.plant matches 1 run scoreboard players add @s daisukes.plant_n 1
