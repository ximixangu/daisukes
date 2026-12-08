# As a big player not sneaking: a footstep every stride (1.2 blocks x size; walking or sprinting, not jumping)
scoreboard players operation @s daisukes.km_cm += @s daisukes.km_walk
scoreboard players operation @s daisukes.km_cm += @s daisukes.km_run
function daisukes:modifiers/katamari/quiet
scoreboard players operation #st daisukes.km = @s daisukes.km_s
scoreboard players operation #st daisukes.km *= #stride daisukes.km
scoreboard players operation #st daisukes.km /= #100 daisukes.km
