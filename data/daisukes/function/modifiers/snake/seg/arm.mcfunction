# As a new segment, at its corner: while its owner touches it (just left it, or came back without fully leaving) it
# doesn't hurt. Once they don't, it does: to everyone, them too. No id (from an earlier activation): removed
execute unless score @s daisukes.sn_id matches 1.. run return run function daisukes:modifiers/snake/seg/retire
scoreboard players operation #me daisukes.sn = @s daisukes.sn_id
execute if entity @a[predicate=daisukes:snake/mine,dx=0,dy=0,dz=0] run return 0
tag @s remove daisukes.sn_fresh
tag @s add daisukes.sn_armed
