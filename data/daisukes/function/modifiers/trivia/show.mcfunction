# As a player: the dialog of their question (_q) with the answers in their order (_r). Where and when they saw it is
# kept (wait)
execute store result storage daisukes:trivia m.q int 1 run scoreboard players get @s daisukes.trivia_q
execute store result storage daisukes:trivia m.r int 1 run scoreboard players get @s daisukes.trivia_r
function daisukes:modifiers/trivia/order with storage daisukes:trivia m
function daisukes:modifiers/trivia/build with storage daisukes:trivia m
function daisukes:modifiers/trivia/open with storage daisukes:trivia show
function daisukes:modifiers/trivia/where
scoreboard players operation @s daisukes.trivia_w = #w daisukes.trivia
scoreboard players operation @s daisukes.trivia_g = #now daisukes.trivia
