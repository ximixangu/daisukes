function daisukes:modifiers/gorguns_gaze/reset_timer

# Random spot on a sphere around the player: in front or to the sides (up to ±110 degrees from where they look), from
# 45 degrees above to 10 below eye level, 7 to 11 blocks away
execute store result storage daisukes:gorgun spawn.yaw int 1 run random value -110..110
execute store result storage daisukes:gorgun spawn.pitch int 1 run random value -45..10
execute store result storage daisukes:gorgun spawn.dist int 1 run random value 7..11
function daisukes:modifiers/gorguns_gaze/summon_eye with storage daisukes:gorgun spawn
