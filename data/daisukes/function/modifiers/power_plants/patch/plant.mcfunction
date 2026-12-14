# At the block center where the patch's first sprout comes up (spot/found). The rest, around it (patch/extra)
scoreboard players set #found daisukes.plant 1
function daisukes:modifiers/power_plants/sprout/new
scoreboard players remove #left daisukes.plant 1
playsound minecraft:item.bone_meal.use hostile @a ~ ~ ~ 1 0.8
playsound minecraft:block.rooted_dirt.break hostile @a ~ ~ ~ 0.8 1.2
scoreboard players set #tries2 daisukes.plant 0
execute if score #left daisukes.plant matches 1.. run function daisukes:modifiers/power_plants/patch/extra
