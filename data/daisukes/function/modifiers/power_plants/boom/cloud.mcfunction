# Com a nuvol d'efectes nou, on es (cada tick es miren els que no s'havien mirat). Quan un creeper esclata, deixa un
# nuvol amb els efectes que tenia; els del jardi arrencats porten luck (grow/luck), de nivell 1, 2 o 3 segons la fase. Si
# en porta, aqui ha esclatat un creeper del jardi: escampa grans de polvora (boom/burst) i el nuvol desapareix abans no
# faci res (fins al tick 10 no dona cap efecte)
tag @s add daisukes.plant_cloud
execute unless data entity @s potion_contents.custom_effects[{id: "minecraft:luck"}] run return 0
scoreboard players set #st daisukes.plant 0
execute store result score #st daisukes.plant run data get entity @s potion_contents.custom_effects[{id: "minecraft:luck"}].amplifier
scoreboard players operation #left daisukes.plant = #seeds1 daisukes.plant
execute if score #st daisukes.plant matches 1 run scoreboard players operation #left daisukes.plant = #seeds2 daisukes.plant
execute if score #st daisukes.plant matches 2.. run scoreboard players operation #left daisukes.plant = #seeds3 daisukes.plant
function daisukes:modifiers/power_plants/boom/burst
kill @s
