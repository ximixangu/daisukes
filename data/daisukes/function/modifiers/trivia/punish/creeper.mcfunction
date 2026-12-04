# Un creeper xiuxiueja darrere seu i, al cap d'1,5 s, esclata (creeper_boom): 4 cors, cap bloc
function daisukes:modifiers/trivia/linger_end
playsound minecraft:entity.creeper.primed hostile @a ~ ~ ~ 1 1
tag @s add daisukes.trivia_boom
scoreboard players set @s daisukes.trivia_e 30
