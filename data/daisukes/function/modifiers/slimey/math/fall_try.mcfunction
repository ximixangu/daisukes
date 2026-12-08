# Macro {i, a, b}: as the player, #ok 1 if their fall (the game's) reaches "i.ab5" blocks
$execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {movement: {fall_distance: {min: $(i).$(a)$(b)5}}}} run scoreboard players set #ok daisukes.slimey 1
