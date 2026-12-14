# The first solid block of the ray. If several were possible (#tie), only if it's one of them
execute if score #tie daisukes.falling matches 1 unless entity @e[type=minecraft:marker,tag=daisukes.falling_cand,distance=..0.1] run return 0
return run function daisukes:modifiers/falling_blocks/found
