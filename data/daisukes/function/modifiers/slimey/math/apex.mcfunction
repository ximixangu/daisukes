# As a player coming back from a bounce: #u, the first downward speed (hundred-thousandths, positive) of the bounce they
# left with (slimey_v). It rises, and each tick v = (v - g) x 0.98, until it stops rising
scoreboard players operation #u daisukes.slimey = @s daisukes.slimey_v
scoreboard players set #i daisukes.slimey 0
execute if score #u daisukes.slimey matches 1.. run function daisukes:modifiers/slimey/math/apex_step
scoreboard players operation #u daisukes.slimey *= #-1 daisukes.slimey
