# As the player: #vx and #vz, their sideways velocity (ten-thousandths) according to the client (their last move).
# Still sideways, 0
scoreboard players set #vx daisukes.slimey 0
scoreboard players set #vz daisukes.slimey 0
execute if predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {movement: {horizontal_speed: {max: 0.1}}}} run return 0
data modify storage daisukes:slimey t.a set value "x"
function daisukes:modifiers/slimey/math/axis
scoreboard players operation #vx daisukes.slimey = #lo daisukes.slimey
data modify storage daisukes:slimey t.a set value "z"
function daisukes:modifiers/slimey/math/axis
scoreboard players operation #vz daisukes.slimey = #lo daisukes.slimey
