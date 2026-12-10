# The crash: slow falling goes (it was only for the way down) and 4 hearts, at most their health minus 1
scoreboard players reset @s daisukes.trivia_lev
effect clear @s minecraft:slow_falling
playsound minecraft:entity.player.big_fall player @a ~ ~ ~ 1 1
function daisukes:modifiers/trivia/hurt {n: 8, type: "minecraft:fall"}
