# An anvil out of nowhere on their head: 6 hearts (the helmet takes some of it), and dazed for 10 s
particle minecraft:block{block_state: "minecraft:anvil"} ~ ~2 ~ 0.3 0.1 0.3 0 30
playsound minecraft:block.anvil.land block @a ~ ~ ~ 1 1
function daisukes:modifiers/trivia/hurt {n: 12, type: "minecraft:falling_anvil"}
effect give @s minecraft:nausea 10 0
