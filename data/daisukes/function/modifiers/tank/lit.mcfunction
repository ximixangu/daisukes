# Lit mines (if any: #lit): countdown and blast. #lit counts the remaining ones again, and with none left they aren't
# searched until another one lights
scoreboard players set #lit daisukes.tk 0
execute as @e[type=minecraft:block_display,tag=daisukes.tk_lit] at @s run function daisukes:modifiers/tank/mine/fuse
