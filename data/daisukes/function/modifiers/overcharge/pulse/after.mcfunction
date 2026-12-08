# Macro {rh}. As the pulse, after the discharge: the wave reaches the edge (2 ticks) and sparks remain; 8 ticks and gone
scoreboard players add @s daisukes.oc_a2 1
execute if score @s daisukes.oc_a2 matches 8.. run return run kill @s
execute if entity @s[tag=daisukes.oc_grounded] run return run particle minecraft:electric_spark ~ ~-0.5 ~ 0.05 0.4 0.05 0.02 2 force
execute if score @s daisukes.oc_a2 matches 1 run function daisukes:modifiers/overcharge/pulse/ring with storage daisukes:overcharge config.ring2
execute if score @s daisukes.oc_a2 matches 2 run function daisukes:modifiers/overcharge/pulse/ring with storage daisukes:overcharge config.ring3
$particle minecraft:electric_spark ~ ~0.1 ~ $(rh) 0 $(rh) 0 2 force
