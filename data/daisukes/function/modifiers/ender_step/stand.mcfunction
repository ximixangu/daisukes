# As a player, at the stepped block: can they stay? (#done = 1 if there's ground 3 blocks down or less)
scoreboard players set #probe daisukes.ender_step 1
scoreboard players set #h daisukes.ender_step 0
execute align y unless predicate daisukes:ender_step/open run scoreboard players set #done daisukes.ender_step 1
execute if score #done daisukes.ender_step matches 0 align y run function daisukes:modifiers/ender_step/down
