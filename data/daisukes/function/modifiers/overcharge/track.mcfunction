# As a new mob near a player, at the player's position (whatever is summoned for the mob uses at @s): joins the network.
# With two players nearby it shows up twice in the same tick: only the first counts
execute if predicate daisukes:overcharge/tracked run return 0
execute if score #count daisukes.oc >= #max_mobs daisukes.oc run return 0
scoreboard players add #count daisukes.oc 1
execute store result score @s daisukes.oc_id run scoreboard players add #next daisukes.oc 1
tag @s add daisukes.oc_mob
# (a mob that just converted may have inherited the previous one's tags)
tag @s remove daisukes.oc_odd
tag @s remove daisukes.oc_ride
scoreboard players set @s daisukes.oc_l1 0
scoreboard players set @s daisukes.oc_l2 0
scoreboard players set @s daisukes.oc_l3 0
# Half of the network is checked on even ticks and the other half on odd ones
scoreboard players operation #p daisukes.oc = @s daisukes.oc_id
scoreboard players operation #p daisukes.oc %= #2 daisukes.oc
execute if score #p daisukes.oc matches 1 run tag @s add daisukes.oc_odd
# Rideable mobs can't carry anything on top (they couldn't be ridden anymore): a shadow follows them. The rest, a
# marker on top (a mob that just converted may already carry the previous one's)
execute if entity @s[type=#daisukes:rideable] run tag @s add daisukes.oc_ride
execute if entity @s[tag=daisukes.oc_ride] run return run function daisukes:modifiers/overcharge/shadow/new
execute on passengers if entity @s[tag=daisukes.oc_rider] run return 0
tag @s add daisukes.oc_new
execute at @s summon minecraft:marker run function daisukes:modifiers/overcharge/attach
tag @s remove daisukes.oc_new
