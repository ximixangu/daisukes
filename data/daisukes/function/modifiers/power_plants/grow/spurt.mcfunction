# As a garden creeper reaching the next stage (big or giant), where it is: a growth spurt, with the new values
# (grow/stage)
scoreboard players add @s daisukes.plant_g 1
function daisukes:modifiers/power_plants/grow/stage
particle minecraft:happy_villager ~ ~1.5 ~ 0.6 0.8 0.6 0 15
particle minecraft:composter ~ ~1 ~ 0.5 0.6 0.5 0 10
playsound minecraft:block.big_dripleaf.tilt_up hostile @a ~ ~ ~ 1.5 0.6
playsound minecraft:item.bone_meal.use hostile @a ~ ~ ~ 1.5 0.5
