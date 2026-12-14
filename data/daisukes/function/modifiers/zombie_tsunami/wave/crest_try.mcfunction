# As the wave's player: a spot mid-front, 18-22 blocks away and up to 4 to either side (crest_at). If the rider
# doesn't fit, another, up to #tries
execute store result storage daisukes:zombie_tsunami arg.x int 1 run random value -4..4
execute store result storage daisukes:zombie_tsunami arg.z int 1 run random value 18..22
function daisukes:modifiers/zombie_tsunami/wave/crest_at with storage daisukes:zombie_tsunami arg
scoreboard players remove #tries daisukes.zt 1
execute if score #ok daisukes.zt matches 0 if score #tries daisukes.zt matches 1.. run function daisukes:modifiers/zombie_tsunami/wave/crest_try
