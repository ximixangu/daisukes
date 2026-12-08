# As whoever dropped it: it stops glowing (the rest of the stack too) and, if links are left, another one glows
function daisukes:modifiers/anchor/unmark_all
tag @s remove daisukes.anchor_m
tag @s add daisukes.anchor_once
playsound minecraft:block.chain.break player @s ~ ~ ~ 0.6 1.6
particle minecraft:enchanted_hit ~ ~1 ~ 0.3 0.4 0.3 0.1 8 force @a[distance=..48]
execute if score #links daisukes.anchor matches 1.. run function daisukes:modifiers/anchor/mark
