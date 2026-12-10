# As a player who didn't answer in time: the dialog closes, and it counts as a wrong answer
dialog clear @s
playsound minecraft:entity.villager.no master @s ~ ~ ~ 0.8 1
execute store result storage daisukes:trivia m.q int 1 run scoreboard players get @s daisukes.trivia_q
function daisukes:modifiers/trivia/load with storage daisukes:trivia m
function daisukes:modifiers/trivia/fail
