# Com a jugador, on es: queden #warn ticks per a la seva onada. Es tria d'on vindra (aim) i se senten els primers
# gemecs, lluny, d'aquella banda (warn_at), o de tot arreu (warn_all). Si no hi ha on posar-se, aquesta onada no vindra
# i no se sent res (-2). En pacific no hi ha zombis: tampoc
execute store result score #diff daisukes.zt run difficulty
execute if score #diff daisukes.zt matches 0 run return run scoreboard players set @s daisukes.zt_dir -2
function daisukes:modifiers/zombie_tsunami/wave/aim
execute if score @s daisukes.zt_dir matches -2 run return 0
execute unless score @s daisukes.zt_dir matches 0.. run return run function daisukes:modifiers/zombie_tsunami/wave/warn_all
execute store result storage daisukes:zombie_tsunami arg.yaw int 1 run scoreboard players get @s daisukes.zt_dir
function daisukes:modifiers/zombie_tsunami/wave/warn_at with storage daisukes:zombie_tsunami arg
