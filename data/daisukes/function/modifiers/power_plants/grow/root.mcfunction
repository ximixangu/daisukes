# As a sprout, where it is (every #root_step ticks): it grows 1 %. In the last 12 % it wiggles and, at a creeper's
# size, it uproots itself
scoreboard players add @s daisukes.plant_s 1
execute store result storage daisukes:power_plants arg.s double 0.01 run scoreboard players get @s daisukes.plant_s
function daisukes:modifiers/power_plants/grow/size with storage daisukes:power_plants arg
execute if score @s daisukes.plant_s >= #twitch daisukes.plant run function daisukes:modifiers/power_plants/grow/twitch
execute if score @s daisukes.plant_s matches 100.. run function daisukes:modifiers/power_plants/grow/bloom
