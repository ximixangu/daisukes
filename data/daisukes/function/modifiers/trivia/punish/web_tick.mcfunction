# As a cobweb marker, at it
scoreboard players remove @s daisukes.trivia_web 1
execute if score @s daisukes.trivia_web matches ..0 run function daisukes:modifiers/trivia/punish/web_off
