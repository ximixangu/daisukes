# Macro {d}. As a scared player, where they are: every hidden mob close enough appears at once (reveal), with a single
# scream from the nearest one (fx/scream). They can't be scared again for #cooldown ticks
$tag @e[tag=daisukes.sp_hid,distance=..$(d)] add daisukes.sp_new
execute as @e[tag=daisukes.sp_new] at @s run function daisukes:modifiers/spooky/reveal
execute at @n[tag=daisukes.sp_new] run function daisukes:modifiers/spooky/fx/scream
tag @e[tag=daisukes.sp_new] remove daisukes.sp_new
scoreboard players operation @s daisukes.sp_cd = #cooldown daisukes.sp
