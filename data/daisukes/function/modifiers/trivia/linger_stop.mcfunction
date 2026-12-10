# As a player: every punishment that lasts ends without doing its thing (the creeper doesn't blow up, there's no crash
# landing, the hunger stops); the pumpkin, the jelly legs and the missing hearts and armor go
scoreboard players reset @s daisukes.trivia_boom
scoreboard players reset @s daisukes.trivia_dizzy
scoreboard players reset @s daisukes.trivia_lev
scoreboard players reset @s daisukes.trivia_hunger
function daisukes:modifiers/trivia/punish/pumpkin_off
function daisukes:modifiers/trivia/punish/jelly_off
function daisukes:modifiers/trivia/punish/frail_off
function daisukes:modifiers/trivia/punish/brittle_off
tag @s remove daisukes.trivia_linger
