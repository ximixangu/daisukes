# Una enclusa de mentida al cap: 2 cors (i el casc se'n ressent)
particle minecraft:block{block_state: "minecraft:anvil"} ~ ~2 ~ 0.3 0.1 0.3 0 30
playsound minecraft:block.anvil.land block @a ~ ~ ~ 1 1
function daisukes:modifiers/trivia/hurt {n: 4, type: "minecraft:falling_anvil"}
