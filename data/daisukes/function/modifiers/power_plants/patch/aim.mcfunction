# As a player, where they are: a horizontal ray from the eyes, #dmin to #dmax blocks (patch/step). The first 4, any
# which way; the next 4, along the four cardinal directions (in a corridor or a mine, there's only room lengthwise)
scoreboard players add #tries daisukes.plant 1
execute store result score #d daisukes.plant run random value 0..1000000
scoreboard players operation #d daisukes.plant %= #d_span daisukes.plant
scoreboard players operation #d daisukes.plant += #dmin daisukes.plant
execute if score #tries daisukes.plant matches ..4 store result storage daisukes:power_plants arg.yaw int 1 run random value 0..359
execute if score #tries daisukes.plant matches 5 store result storage daisukes:power_plants arg.yaw int 90 run random value 0..3
execute if score #tries daisukes.plant matches 6.. run function daisukes:modifiers/power_plants/patch/turn
scoreboard players set #steps daisukes.plant 0
function daisukes:modifiers/power_plants/patch/ray with storage daisukes:power_plants arg
execute if score #found daisukes.plant matches 0 if score #tries daisukes.plant matches ..7 run function daisukes:modifiers/power_plants/patch/aim
