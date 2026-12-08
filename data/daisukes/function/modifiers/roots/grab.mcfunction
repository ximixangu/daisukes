# As a still or sneaking player, on the next tick: the tufts spring out and the ropes grab them by the feet
execute as @e[type=minecraft:block_display,tag=daisukes.roots_tuft,tag=daisukes.roots_mine,tag=!daisukes.roots_dying] run function daisukes:modifiers/roots/burst
function daisukes:modifiers/roots/bind
