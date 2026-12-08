# As a holder who just hit. Whom? The nearest one hurt this tick (HurtTime 10).
# Living things only; no armor stands or bosses
tag @e[distance=..6,tag=!daisukes.potato2_holder,type=!armor_stand,type=!ender_dragon,type=!wither,nbt={HurtTime: 10s},sort=nearest,limit=1] add daisukes.potato2_next
execute unless entity @e[tag=daisukes.potato2_next] run return 0

tag @s remove daisukes.potato2_holder
particle minecraft:firework ~ ~2.2 ~ 0.2 0.2 0.2 0.05 10
execute as @e[type=item_display,tag=daisukes.potato2] run data merge entity @s {teleport_duration: 6}
execute as @e[tag=daisukes.potato2_next] at @s run function daisukes:modifiers/hot_potato/receive
