# Burned out of nowhere: 5 hearts, and no fire left on them
particle minecraft:flame ~ ~1 ~ 0.3 0.6 0.3 0.03 60
playsound minecraft:item.firecharge.use player @a ~ ~ ~ 1 1
function daisukes:modifiers/trivia/hurt {n: 10, type: "minecraft:on_fire"}
