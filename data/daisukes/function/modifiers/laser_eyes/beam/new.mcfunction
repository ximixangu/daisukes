# As a player without their two lasers (just arrived, respawned, teleported far...): old ones go and two new ones come,
# already rotated like them (otherwise others would see them turn from 0 on appearing)
execute as @e[type=minecraft:block_display,tag=daisukes.le_beam] if score @s daisukes.le_id = #me daisukes.le run kill @s
data modify storage daisukes:laser_eyes m.rot set from entity @s Rotation
execute anchored eyes positioned ^ ^ ^-4.5 run function daisukes:modifiers/laser_eyes/beam/summon with storage daisukes:laser_eyes m
scoreboard players reset @s daisukes.le_len
