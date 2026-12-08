# As a player, at their feet. Junk on the ground: when walking, mostly where they're heading (they'll pick it up by
# accident); otherwise around them
scoreboard players set @s daisukes.junk_drop 0

# Walking direction, from the keys pressed and the look: forward (+1) or back (-1), left (+1) or right (-1)
scoreboard players set #junk_f daisukes.math 0
scoreboard players set #junk_l daisukes.math 0
execute if predicate daisukes:junk/forward run scoreboard players add #junk_f daisukes.math 1
execute if predicate daisukes:junk/backward run scoreboard players remove #junk_f daisukes.math 1
execute if predicate daisukes:junk/left run scoreboard players add #junk_l daisukes.math 1
execute if predicate daisukes:junk/right run scoreboard players remove #junk_l daisukes.math 1

# Still: around. Walking: 3 times in 4 in front of them, the other one around
execute if score #junk_f daisukes.math matches 0 if score #junk_l daisukes.math matches 0 run return run function daisukes:modifiers/junk/around
execute store result score #junk_r daisukes.math run random value 1..4
execute if score #junk_r daisukes.math matches 1 run return run function daisukes:modifiers/junk/around
function daisukes:modifiers/junk/ahead
