# Random rotation and slightly tilted, as if it had struck all at once
execute store result storage daisukes:anchor rot.yaw float 1 run random value 0..359
execute store result storage daisukes:anchor rot.pitch float 1 run random value 7..13
function daisukes:modifiers/anchor/build with storage daisukes:anchor rot
