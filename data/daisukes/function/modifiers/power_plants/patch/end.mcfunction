# As a player, where the ray stopped. Too close (a wall in front): not this one. If not, it looks for ground going
# down (spot/down), at most 8 blocks below the eyes
execute if score #steps daisukes.plant < #dmin daisukes.plant run return 0
scoreboard players set #down daisukes.plant 0
scoreboard players set #down_max daisukes.plant 9
scoreboard players set #mode daisukes.plant 1
execute align xyz positioned ~0.5 ~ ~0.5 run function daisukes:modifiers/power_plants/spot/down
