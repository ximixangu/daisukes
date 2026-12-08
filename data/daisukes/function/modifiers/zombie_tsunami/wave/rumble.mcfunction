# Com a jugador, on es: queden #bang ticks per a la seva onada. Un cop de porta i mes gemecs, ja mes a prop, de la
# banda d'on vindra (rumble_at) o de tot arreu (rumble_all). Si no vindra (-2) o en pacific, res
execute if score @s daisukes.zt_dir matches -2 run return 0
execute store result score #diff daisukes.zt run difficulty
execute if score #diff daisukes.zt matches 0 run return 0
execute unless score @s daisukes.zt_dir matches 0.. run return run function daisukes:modifiers/zombie_tsunami/wave/rumble_all
execute store result storage daisukes:zombie_tsunami arg.yaw int 1 run scoreboard players get @s daisukes.zt_dir
function daisukes:modifiers/zombie_tsunami/wave/rumble_at with storage daisukes:zombie_tsunami arg
