# The block where a placed block's ray stops. If several were possible, only if it's one of them
# (#tie 1: among those of the type in hand; 2: any)
execute if score #tie daisukes.earth matches 1 unless entity @e[type=minecraft:marker,tag=daisukes.earth_cand,tag=daisukes.earth_ctype,distance=..0.1] run return 0
execute if score #tie daisukes.earth matches 2 unless entity @e[type=minecraft:marker,tag=daisukes.earth_cand,distance=..0.1] run return 0
function daisukes:modifiers/living_earth/place_mark
