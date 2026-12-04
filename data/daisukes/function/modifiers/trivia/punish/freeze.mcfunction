particle minecraft:snowflake ~ ~1 ~ 0.4 0.6 0.4 0.02 60
playsound minecraft:entity.player.hurt_freeze player @a ~ ~ ~ 1 1
function daisukes:modifiers/trivia/hurt {n: 3, type: "minecraft:freeze"}
effect give @s minecraft:slowness 10 1
