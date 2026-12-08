# As a player who bounced: once the server has seen them in the air (daisukes.slimey_air), the next fall is the
# bounce's. Not if they land without bouncing, or if after 3 s they still haven't been seen in the air (the push didn't
# reach them)
execute unless predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {flags: {is_on_ground: true}}} run tag @s add daisukes.slimey_air
execute if entity @s[tag=daisukes.slimey_air] if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {flags: {is_on_ground: true}}} run return run function daisukes:modifiers/slimey/chain_end
scoreboard players remove @s daisukes.slimey_t 1
execute unless entity @s[tag=daisukes.slimey_air] if score @s daisukes.slimey_t matches ..0 run function daisukes:modifiers/slimey/chain_end
