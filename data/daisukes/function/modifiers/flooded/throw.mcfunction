# As a player, at their feet. One of the 8 directions around them, 3 blocks away
execute store result storage daisukes:temp flooded.yaw int 45 run random value 0..7
function daisukes:modifiers/flooded/throw_at with storage daisukes:temp flooded
