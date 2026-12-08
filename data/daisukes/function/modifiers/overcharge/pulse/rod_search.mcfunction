# As the pulse, on the ground: looks for a lightning rod in 7 x 7 blocks around, from 1 block below to 2 above
scoreboard players set #rod daisukes.oc 0
scoreboard players set #rx daisukes.oc 0
execute positioned ~-3 ~-1 ~-3 run function daisukes:modifiers/overcharge/pulse/rod_row
