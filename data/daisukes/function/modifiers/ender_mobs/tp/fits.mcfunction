# Returns 1 if the mob fits with its feet here. With a target nearby (blink), it doesn't land too far from it. Tall
# ones need one more free block (tp/free); wide ones also the 8 blocks around (feet, head and, if tall, the one above)
execute if score #guard daisukes.em matches 1 unless entity @e[tag=daisukes.em_tgt,distance=..10] run return fail
execute if score #guard daisukes.em matches 2 unless entity @e[tag=daisukes.em_tgt,distance=..16] run return fail
execute if score #tall daisukes.em matches 1 positioned ~ ~2 ~ unless function daisukes:modifiers/ender_mobs/tp/free run return fail
execute if score #wide daisukes.em matches 0 run return 1
execute unless function daisukes:modifiers/ender_mobs/tp/ring run return fail
execute positioned ~ ~1 ~ unless function daisukes:modifiers/ender_mobs/tp/ring run return fail
execute if score #tall daisukes.em matches 1 positioned ~ ~2 ~ unless function daisukes:modifiers/ender_mobs/tp/ring run return fail
return 1
