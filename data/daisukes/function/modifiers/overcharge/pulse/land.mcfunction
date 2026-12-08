# As the pulse, that just touched the ground (staying right on the block surface) or entered water
tag @s add daisukes.oc_landed
scoreboard players set @s daisukes.oc_a1 0
execute if block ~ ~ ~ #daisukes:overcharge/liquid unless block ~ ~ ~ minecraft:lava run tag @s add daisukes.oc_wet
execute unless block ~ ~ ~ #daisukes:overcharge/liquid align y run tp @s ~ ~ ~
particle minecraft:electric_spark ~ ~0.1 ~ 0.3 0.05 0.3 0.15 16 force
playsound minecraft:block.copper_bulb.turn_on hostile @a ~ ~ ~ 0.8 0.7
# A lightning rod within 3 blocks takes the discharge (not in water)
execute if score #rods daisukes.oc matches 1 unless entity @s[tag=daisukes.oc_wet] run function daisukes:modifiers/overcharge/pulse/rod_search
