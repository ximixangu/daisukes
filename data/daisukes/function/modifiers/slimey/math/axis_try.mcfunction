# Macro {a, s, i, f}: com al jugador, #ok 1 si la seva velocitat en l'eix a arriba a "s i.f" blocs/s
$execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {movement: {$(a): {min: $(s)$(i).$(f)}}}} run scoreboard players set #ok daisukes.slimey 1
