# A bolt out of nowhere: thunder, sparks, 6 hearts and blinded by the flash for 3 s (no fire)
particle minecraft:electric_spark ~ ~1 ~ 0.4 1 0.4 0.2 80
playsound minecraft:entity.lightning_bolt.thunder weather @a ~ ~ ~ 1 1
playsound minecraft:entity.lightning_bolt.impact weather @a ~ ~ ~ 1 1
function daisukes:modifiers/trivia/hurt {n: 12, type: "minecraft:lightning_bolt"}
effect give @s minecraft:blindness 3 0
