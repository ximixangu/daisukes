# Com a creeper del jardi que passa a la fase seguent (gran o gegant), on es: estirada, amb els valors nous (grow/stage)
scoreboard players add @s daisukes.plant_g 1
function daisukes:modifiers/power_plants/grow/stage
particle minecraft:happy_villager ~ ~1.5 ~ 0.6 0.8 0.6 0 15
particle minecraft:composter ~ ~1 ~ 0.5 0.6 0.5 0 10
playsound minecraft:block.big_dripleaf.tilt_up hostile @a ~ ~ ~ 1.5 0.6
playsound minecraft:item.bone_meal.use hostile @a ~ ~ ~ 1.5 0.5
