# Com al jugador que ha rebotat: quan el servidor ja l'ha vist enlaire (daisukes.slimey_air), la caiguda seguent es la
# del rebot. Si torna a terra sense rebotar, o si al cap de 3 s encara no se l'ha vist enlaire (l'empenta no li ha
# arribat), ja no
execute unless predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {flags: {is_on_ground: true}}} run tag @s add daisukes.slimey_air
execute if entity @s[tag=daisukes.slimey_air] if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {flags: {is_on_ground: true}}} run return run function daisukes:modifiers/slimey/chain_end
scoreboard players remove @s daisukes.slimey_t 1
execute unless entity @s[tag=daisukes.slimey_air] if score @s daisukes.slimey_t matches ..0 run function daisukes:modifiers/slimey/chain_end
