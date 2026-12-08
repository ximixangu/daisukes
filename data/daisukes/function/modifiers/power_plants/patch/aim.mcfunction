# Com a jugador, on es: un raig horitzontal des dels ulls, de #dmin a #dmax blocs (patch/step). Els 4 primers, cap a
# on sigui; els 4 seguents, pels quatre punts cardinals (en un passadis o una mina, nomes hi ha lloc al llarg)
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
