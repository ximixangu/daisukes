# Com al jugador de l'onada (tag daisukes.zt_me), on es: en surten #count, d'un en un (members). Els porquins
# zombificats hi venen enfadats durant 1 minut (#anger_end, en temps de joc). Al capdavant, de tant en tant, un genet
# (crest; nomes a l'Overworld, amb un front i a partir de l'onada #crest_from). I l'onada arriba esbotzant una porta
execute store result score #anger_end daisukes.zt run time query gametime
scoreboard players add #anger_end daisukes.zt 1200
execute store result storage daisukes:zombie_tsunami arg.yaw int 1 run scoreboard players get @s daisukes.zt_dir
function daisukes:modifiers/zombie_tsunami/wave/members
execute if score #spawned daisukes.zt matches 1.. if score @s daisukes.zt_dir matches 0.. if score @s daisukes.zt_n >= #crest_n daisukes.zt unless dimension minecraft:the_nether unless dimension minecraft:the_end run function daisukes:modifiers/zombie_tsunami/wave/crest
execute if score #spawned daisukes.zt matches 1.. if score @s daisukes.zt_dir matches 0.. run function daisukes:modifiers/zombie_tsunami/wave/crash with storage daisukes:zombie_tsunami arg
execute if score #spawned daisukes.zt matches 1.. unless score @s daisukes.zt_dir matches 0.. run function daisukes:modifiers/zombie_tsunami/wave/crash_all
