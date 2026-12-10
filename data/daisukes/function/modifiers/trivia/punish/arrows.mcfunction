# A volley of arrows out of nowhere: 4 hearts, and one in the knee: slowness II for 15 s
particle minecraft:crit ~ ~1.5 ~ 0.4 0.6 0.4 0.4 40
playsound minecraft:entity.skeleton.shoot hostile @a ~ ~ ~ 1 1
playsound minecraft:entity.arrow.hit_player player @s ~ ~ ~ 1 1
function daisukes:modifiers/trivia/hurt {n: 8, type: "minecraft:arrow"}
effect give @s minecraft:slowness 15 1
