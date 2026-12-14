# As a new gunpowder grain: it shoots up and to a random side (it lands 1-4 blocks from the explosion)
tag @s remove daisukes.plant_new
execute store result storage daisukes:power_plants fling[0] double 0.01 run random value -20..20
execute store result storage daisukes:power_plants fling[1] double 0.01 run random value 25..40
execute store result storage daisukes:power_plants fling[2] double 0.01 run random value -20..20
data modify entity @s Motion set from storage daisukes:power_plants fling
