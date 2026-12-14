# The next cardinal direction: 90 degrees more (arg.yaw)
execute store result score #y daisukes.plant run data get storage daisukes:power_plants arg.yaw
scoreboard players add #y daisukes.plant 90
execute if score #y daisukes.plant matches 360.. run scoreboard players remove #y daisukes.plant 360
execute store result storage daisukes:power_plants arg.yaw int 1 run scoreboard players get #y daisukes.plant
