# Com al jugador: #vx i #vz, la velocitat de costat (deumilesimes) que porta segons el client (el que s'ha mogut l'ultim
# cop). Quiet de costat, 0
scoreboard players set #vx daisukes.slimey 0
scoreboard players set #vz daisukes.slimey 0
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {movement: {horizontal_speed: {max: 0.1}}}} run return 0
data modify storage daisukes:slimey t.a set value "x"
function daisukes:modifiers/slimey/math/axis
scoreboard players operation #vx daisukes.slimey = #lo daisukes.slimey
data modify storage daisukes:slimey t.a set value "z"
function daisukes:modifiers/slimey/math/axis
scoreboard players operation #vz daisukes.slimey = #lo daisukes.slimey
