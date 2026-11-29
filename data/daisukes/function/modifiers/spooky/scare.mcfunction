# Macro: {d}. Com a jugador que s'espanta, on es: tots els mobs amagats que te prou a prop apareixen de cop (reveal),
# amb un sol crit des del mes proper (fx/scream). Fins d'aqui a #cooldown ticks no es tornara a espantar
$tag @e[tag=daisukes.sp_hid,distance=..$(d)] add daisukes.sp_new
execute as @e[tag=daisukes.sp_new] at @s run function daisukes:modifiers/spooky/reveal
execute at @n[tag=daisukes.sp_new] run function daisukes:modifiers/spooky/fx/scream
tag @e[tag=daisukes.sp_new] remove daisukes.sp_new
scoreboard players operation @s daisukes.sp_cd = #cooldown daisukes.sp
