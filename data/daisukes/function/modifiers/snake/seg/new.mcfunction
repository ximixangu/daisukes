# As a new segment (block_display), at the corner of its square: whose it is (#me), in which order (#seq) and its look.
# It doesn't hurt until its owner has fully left it (sn_fresh, seg/arm)
tag @s add daisukes.sn
tag @s add daisukes.sn_seg
tag @s add daisukes.sn_fresh
tag @s add daisukes.sn_new
scoreboard players operation @s daisukes.sn_id = #me daisukes.sn
scoreboard players operation @s daisukes.sn_seq = #seq daisukes.sn
function daisukes:modifiers/snake/seg/look with storage daisukes:snake config
