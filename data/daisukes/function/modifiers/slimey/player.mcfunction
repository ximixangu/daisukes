# As each living (non-spectator) player, where they are. No fall hurts: if they already have it, nothing happens (so
# respawned players get it too)
attribute @s minecraft:fall_damage_multiplier modifier add daisukes:slimey -1 add_multiplied_total
tag @s add daisukes.slimey
# Gliding with elytra isn't free fall: that fall doesn't bounce. Until they're back on the ground without gliding
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {flags: {is_fall_flying: true}}} run tag @s add daisukes.slimey_glide
execute if score @s daisukes.slimey_cm >= #min_cm daisukes.slimey run function daisukes:modifiers/slimey/land
execute if entity @s[tag=daisukes.slimey_up] run function daisukes:modifiers/slimey/flight
execute if entity @s[tag=daisukes.slimey_glide] if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {flags: {is_on_ground: true, is_fall_flying: false}}} run tag @s remove daisukes.slimey_glide
