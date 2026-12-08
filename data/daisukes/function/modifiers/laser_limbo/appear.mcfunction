# As a new laser: moves back 12 blocks (from there it comes toward the player) and lights up with a spark at each end
tag @s remove daisukes.laser_new
tp @s ^ ^ ^-12
execute at @s run particle minecraft:end_rod ^12 ^ ^ 0.1 0.1 0.1 0.05 12 force
execute at @s run particle minecraft:end_rod ^-12 ^ ^ 0.1 0.1 0.1 0.05 12 force
# Low sound for red ones and high for blue: you know which is coming without looking
execute if entity @s[tag=daisukes.laser_low] at @s run playsound minecraft:block.beacon.power_select hostile @a ~ ~ ~ 1.5 0.7
execute if entity @s[tag=daisukes.laser_high] at @s run playsound minecraft:block.beacon.power_select hostile @a ~ ~ ~ 1.5 1.5
