# Macro {a, s, i, f}: as the player, #ok 1 if their velocity on axis a reaches "s i.f" blocks/s
$execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {movement: {$(a): {min: $(s)$(i).$(f)}}}} run scoreboard players set #ok daisukes.slimey 1
