# As a player, at their feet. Random spot around them, 2-5 blocks away
execute store result storage daisukes:temp junk.yaw int 1 run random value 0..359
execute store result storage daisukes:temp junk.dist int 1 run random value 2..5
function daisukes:modifiers/junk/around_at with storage daisukes:temp junk
