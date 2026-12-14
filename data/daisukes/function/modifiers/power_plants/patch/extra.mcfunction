# At the block center of the patch's first sprout: another sprout 2 blocks away at most (patch/near), if there's
# ground (from 2 blocks up to 2 down). Until none are missing, or 10 tries
scoreboard players add #tries2 daisukes.plant 1
execute store result storage daisukes:power_plants arg.dx int 1 run random value -2..2
execute store result storage daisukes:power_plants arg.dz int 1 run random value -2..2
scoreboard players set #down daisukes.plant 0
scoreboard players set #down_max daisukes.plant 5
scoreboard players set #mode daisukes.plant 2
function daisukes:modifiers/power_plants/patch/near with storage daisukes:power_plants arg
execute if score #left daisukes.plant matches 1.. if score #tries2 daisukes.plant matches ..9 run function daisukes:modifiers/power_plants/patch/extra
