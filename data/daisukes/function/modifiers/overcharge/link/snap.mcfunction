# As a network mob: the beam broke (the other mob is gone, too far or a block in the way). If it was active, it crackles
scoreboard players set #res daisukes.oc 0
tag @e[tag=daisukes.oc_b] remove daisukes.oc_b
execute if score #age daisukes.oc >= #beam_charge daisukes.oc run particle minecraft:electric_spark ~ ~1 ~ 0.2 0.3 0.2 0.05 8 force
execute if score #age daisukes.oc >= #beam_charge daisukes.oc run playsound minecraft:block.copper_bulb.turn_off hostile @a ~ ~ ~ 0.5 1.2
