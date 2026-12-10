# Frozen: 3 hearts, and slowness IV for 20 s
particle minecraft:snowflake ~ ~1 ~ 0.4 0.6 0.4 0.02 60
playsound minecraft:entity.player.hurt_freeze player @a ~ ~ ~ 1 1
function daisukes:modifiers/trivia/hurt {n: 6, type: "minecraft:freeze"}
effect give @s minecraft:slowness 20 3
