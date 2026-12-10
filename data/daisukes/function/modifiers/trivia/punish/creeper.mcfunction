# A creeper hisses right behind them and, 1.5 s later, it blows up (creeper_boom): 8 hearts, no blocks broken. One
# already hissing blows up right now
execute if score @s daisukes.trivia_boom matches 1.. run function daisukes:modifiers/trivia/punish/creeper_boom
playsound minecraft:entity.creeper.primed hostile @a ~ ~ ~ 1 1
scoreboard players set @s daisukes.trivia_boom 30
tag @s add daisukes.trivia_linger
