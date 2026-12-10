# As a dizzy player, at their feet and with their rotation: one tick less, and every 4 ticks their view jerks
scoreboard players remove @s daisukes.trivia_dizzy 1
scoreboard players operation #m daisukes.trivia = @s daisukes.trivia_dizzy
scoreboard players operation #m daisukes.trivia %= #4 daisukes.trivia
execute if score #m daisukes.trivia matches 0 run function daisukes:modifiers/trivia/punish/dizzy_jerk
execute if score @s daisukes.trivia_dizzy matches ..0 run scoreboard players reset @s daisukes.trivia_dizzy
