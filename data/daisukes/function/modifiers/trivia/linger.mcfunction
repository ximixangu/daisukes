# As a player with a punishment that lasts (tag daisukes.trivia_linger), at their feet: one tick less on each of its
# timers, and whatever runs out ends now (the creeper blows up, the pumpkin, the jelly legs and the missing hearts or
# armor go). Dizziness, levitation and hunger have their own tick. With no timer left, the tag goes
scoreboard players remove @s[scores={daisukes.trivia_boom=1..}] daisukes.trivia_boom 1
execute if score @s daisukes.trivia_boom matches ..0 run function daisukes:modifiers/trivia/punish/creeper_boom
scoreboard players remove @s[scores={daisukes.trivia_pump=1..}] daisukes.trivia_pump 1
execute if score @s daisukes.trivia_pump matches ..0 run function daisukes:modifiers/trivia/punish/pumpkin_off
scoreboard players remove @s[scores={daisukes.trivia_jelly=1..}] daisukes.trivia_jelly 1
execute if score @s daisukes.trivia_jelly matches ..0 run function daisukes:modifiers/trivia/punish/jelly_off
scoreboard players remove @s[scores={daisukes.trivia_frail=1..}] daisukes.trivia_frail 1
execute if score @s daisukes.trivia_frail matches ..0 run function daisukes:modifiers/trivia/punish/frail_off
scoreboard players remove @s[scores={daisukes.trivia_brittle=1..}] daisukes.trivia_brittle 1
execute if score @s daisukes.trivia_brittle matches ..0 run function daisukes:modifiers/trivia/punish/brittle_off
execute if score @s daisukes.trivia_dizzy matches 1.. run function daisukes:modifiers/trivia/punish/dizzy_tick
execute if score @s daisukes.trivia_lev matches 1.. run function daisukes:modifiers/trivia/punish/levitation_tick
execute if score @s daisukes.trivia_hunger matches 1.. run function daisukes:modifiers/trivia/punish/hunger_tick
execute if score @s daisukes.trivia_boom matches 1.. run return 0
execute if score @s daisukes.trivia_pump matches 1.. run return 0
execute if score @s daisukes.trivia_jelly matches 1.. run return 0
execute if score @s daisukes.trivia_frail matches 1.. run return 0
execute if score @s daisukes.trivia_brittle matches 1.. run return 0
execute if score @s daisukes.trivia_dizzy matches 1.. run return 0
execute if score @s daisukes.trivia_lev matches 1.. run return 0
execute if score @s daisukes.trivia_hunger matches 1.. run return 0
tag @s remove daisukes.trivia_linger
