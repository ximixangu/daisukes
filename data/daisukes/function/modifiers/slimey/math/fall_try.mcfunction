# Macro {i, a, b}: com al jugador, #ok 1 si la seva caiguda (la del joc) arriba a "i.ab5" blocs
$execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {movement: {fall_distance: {min: $(i).$(a)$(b)5}}}} run scoreboard players set #ok daisukes.slimey 1
