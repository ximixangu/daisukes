# Al centre del bloc del primer brot de la mata: un altre brot a 2 blocs com a molt (patch/near), si hi ha terra (de 2
# blocs amunt a 2 avall). Fins que no en faltin o 10 intents
scoreboard players add #tries2 daisukes.plant 1
execute store result storage daisukes:power_plants arg.dx int 1 run random value -2..2
execute store result storage daisukes:power_plants arg.dz int 1 run random value -2..2
scoreboard players set #down daisukes.plant 0
scoreboard players set #down_max daisukes.plant 5
scoreboard players set #mode daisukes.plant 2
function daisukes:modifiers/power_plants/patch/near with storage daisukes:power_plants arg
execute if score #left daisukes.plant matches 1.. if score #tries2 daisukes.plant matches ..9 run function daisukes:modifiers/power_plants/patch/extra
