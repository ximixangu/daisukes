# Un llamp de mentida: tro, espurnes i 3 cors (sense foc)
particle minecraft:electric_spark ~ ~1 ~ 0.4 1 0.4 0.2 80
playsound minecraft:entity.lightning_bolt.thunder weather @a ~ ~ ~ 1 1
playsound minecraft:entity.lightning_bolt.impact weather @a ~ ~ ~ 1 1
function daisukes:modifiers/trivia/hurt {n: 10, type: "minecraft:lightning_bolt"}
