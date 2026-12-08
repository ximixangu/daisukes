# Every 1 s, new charges wherever you are now
scoreboard players add #fill daisukes.bspot 1
execute if score #fill daisukes.bspot matches 20.. run function daisukes:modifiers/blind_spot/fill

# Unlit and lit charges
execute as @e[type=minecraft:marker,tag=daisukes.bspot,tag=!daisukes.bspot_lit] at @s run function daisukes:modifiers/blind_spot/charge
execute as @e[type=minecraft:marker,tag=daisukes.bspot_lit] at @s run function daisukes:modifiers/blind_spot/fuse
