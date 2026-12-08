# Com a creeper del jardi arrencat: els valors de la seva fase (daisukes.plant_g; activate, cfg.stage1-3). Si la vida
# maxima puja, la vida puja el mateix (grow/heal). I l'efecte luck d'aquella fase (grow/luck)
execute store result score #h0 daisukes.plant run attribute @s minecraft:max_health get 100
execute if score @s daisukes.plant_g matches ..1 run function daisukes:modifiers/power_plants/grow/apply with storage daisukes:power_plants cfg.stage1
execute if score @s daisukes.plant_g matches 2 run function daisukes:modifiers/power_plants/grow/apply with storage daisukes:power_plants cfg.stage2
execute if score @s daisukes.plant_g matches 3.. run function daisukes:modifiers/power_plants/grow/apply with storage daisukes:power_plants cfg.stage3
execute store result score #h1 daisukes.plant run attribute @s minecraft:max_health get 100
scoreboard players operation #h1 daisukes.plant -= #h0 daisukes.plant
execute if score #h1 daisukes.plant matches 1.. run function daisukes:modifiers/power_plants/grow/heal
function daisukes:modifiers/power_plants/grow/luck
