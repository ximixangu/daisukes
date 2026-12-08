# As a network mob, at its feet: the beam to mob #t, if it's still there, hasn't moved away and no block is in the way.
# Returns #res (1 continues, 0 broken) and the age #age
scoreboard players set #res daisukes.oc 0
execute as @e[tag=daisukes.oc_mob,distance=..40,predicate=daisukes:overcharge/is_t,limit=1] run function daisukes:modifiers/overcharge/link/target
execute unless entity @e[tag=daisukes.oc_b] run return run function daisukes:modifiers/overcharge/link/snap
# 1: charging (no damage); 2: active
scoreboard players set #mode daisukes.oc 1
execute if score #age daisukes.oc >= #beam_charge daisukes.oc run scoreboard players set #mode daisukes.oc 2
scoreboard players set #hold daisukes.oc 0
scoreboard players set #steps daisukes.oc 0
scoreboard players operation #max daisukes.oc = #keep_steps daisukes.oc
# The sparks running along the beam start one step (half a block) further on each check
scoreboard players operation #k daisukes.oc = #clock daisukes.oc
scoreboard players operation #k daisukes.oc /= #2 daisukes.oc
scoreboard players operation #k daisukes.oc %= #4 daisukes.oc
scoreboard players add #k daisukes.oc 1
# From this mob's center to the other's (the pointer). The center: from a point 10 blocks away, at feet height, look at
# the mob's eyes; moving 2.95 blocks forward and back along the mirrored direction rises 59 % of the eye height
execute rotated 0 0 positioned ^ ^ ^10 facing entity @s eyes positioned as @s positioned ^ ^ ^2.95 rotated ~180 ~ positioned ^ ^ ^2.95 facing entity @e[type=minecraft:marker,tag=daisukes.oc_pointer,limit=1] feet run function daisukes:modifiers/overcharge/beam/step
execute unless score #res daisukes.oc matches 1 run return run function daisukes:modifiers/overcharge/link/snap
# Charging: advances if nobody is inside (it never activates on a player); on arrival, it activates
execute if score #mode daisukes.oc matches 1 if score #hold daisukes.oc matches 0 run scoreboard players add #age daisukes.oc 2
execute if score #mode daisukes.oc matches 1 if score #age daisukes.oc >= #beam_charge daisukes.oc run function daisukes:modifiers/overcharge/link/live
execute if score #mode daisukes.oc matches 2 run scoreboard players add #live daisukes.oc 1
tag @e[tag=daisukes.oc_b] remove daisukes.oc_b
