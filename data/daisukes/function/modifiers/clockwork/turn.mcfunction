# As the player: how much they turned since the last tick (degrees x10, between -180 and 180)
execute store result score #yaw daisukes.cw run data get entity @s Rotation[0] 10
scoreboard players operation #d daisukes.cw = #yaw daisukes.cw
scoreboard players operation #d daisukes.cw -= @s daisukes.cw_y
scoreboard players operation @s daisukes.cw_y = #yaw daisukes.cw
execute if score #d daisukes.cw matches 1800.. run scoreboard players remove #d daisukes.cw 3600
execute if score #d daisukes.cw matches ..-1800 run scoreboard players add #d daisukes.cw 3600
# Doesn't count during the intro (the key isn't on yet)
execute if score #intro daisukes.cw matches 1.. run return 0
# To the right and fast enough: winds (them, and whoever is right in front with their back turned)
execute if score #d daisukes.cw matches 80.. run return run function daisukes:modifiers/clockwork/wind
# If not turning, the overwinding done while full is soon forgotten
scoreboard players remove @s daisukes.cw_o 600
execute if score @s daisukes.cw_o matches ..-1 run scoreboard players set @s daisukes.cw_o 0
