# As the wave's player: a random spot on any side, 10-18 blocks away (around_at). If there's none, another, up to
# #tries
execute store result storage daisukes:zombie_tsunami arg.ryaw int 1 run random value 0..359
execute store result storage daisukes:zombie_tsunami arg.rz int 1 run random value 10..18
function daisukes:modifiers/zombie_tsunami/wave/around_at with storage daisukes:zombie_tsunami arg
scoreboard players remove #tries daisukes.zt 1
execute if score #ok daisukes.zt matches 0 if score #tries daisukes.zt matches 1.. run function daisukes:modifiers/zombie_tsunami/wave/around
