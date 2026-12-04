tag @s remove daisukes.trivia_boom
particle minecraft:explosion_emitter ~ ~1 ~ 0 0 0 0 1
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 1 1
function daisukes:modifiers/trivia/hurt {n: 8, type: "minecraft:fireworks"}
