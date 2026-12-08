# As a player, at their feet. Random column inside a square of 32 blocks to each side
execute store result storage daisukes:temp anvil.dx int 1 run random value -32..32
execute store result storage daisukes:temp anvil.dz int 1 run random value -32..32
function daisukes:modifiers/anvil_rain/drop with storage daisukes:temp anvil
