# As a new effect cloud, where it is (every tick, the ones not checked yet are checked). When a creeper explodes, it
# leaves a cloud with the effects it had; uprooted garden creepers carry luck (grow/luck), level 1, 2 or 3 by stage.
# If it has it, a garden creeper exploded here: it scatters gunpowder grains (boom/burst) and the cloud vanishes
# before it does anything (it gives no effect until tick 10)
tag @s add daisukes.plant_cloud
execute unless data entity @s potion_contents.custom_effects[{id: "minecraft:luck"}] run return 0
scoreboard players set #st daisukes.plant 0
execute store result score #st daisukes.plant run data get entity @s potion_contents.custom_effects[{id: "minecraft:luck"}].amplifier
scoreboard players operation #left daisukes.plant = #seeds1 daisukes.plant
execute if score #st daisukes.plant matches 1 run scoreboard players operation #left daisukes.plant = #seeds2 daisukes.plant
execute if score #st daisukes.plant matches 2.. run scoreboard players operation #left daisukes.plant = #seeds3 daisukes.plant
function daisukes:modifiers/power_plants/boom/burst
kill @s
