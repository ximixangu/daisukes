# all: one number per question, from #i to #n - 1
data modify storage daisukes:trivia all append value 0
execute store result storage daisukes:trivia all[-1] int 1 run scoreboard players get #i daisukes.trivia
scoreboard players add #i daisukes.trivia 1
execute if score #i daisukes.trivia < #n daisukes.trivia run function daisukes:modifiers/trivia/fill
