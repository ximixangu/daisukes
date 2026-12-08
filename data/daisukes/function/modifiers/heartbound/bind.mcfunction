# As the player: their creaking comes out behind them (with no room, try again in 1 s). From now until the end
function daisukes:modifiers/heartbound/haunt
execute if score #ok daisukes.heart matches 0 run return run scoreboard players set @s daisukes.heart_t 20
tag @s add daisukes.heart_bound
