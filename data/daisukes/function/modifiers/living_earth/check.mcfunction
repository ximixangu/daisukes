# As the cursor, at the center of the block it was looking at
scoreboard players set #has daisukes.earth 1
execute if score @s daisukes.earth_k matches 0 run return 0
execute unless block ~ ~ ~ #daisukes:living_earth/clear run return 0
scoreboard players set @s daisukes.earth_k 0
# It was black (scar_mined handles it), or a block they just placed (they keep it)
execute as @e[type=minecraft:block_display,tag=daisukes.earth_black,tag=daisukes.earth_set,tag=!daisukes.earth_ghost,distance=..0.5] run function daisukes:modifiers/living_earth/scar_mined
execute if entity @e[type=minecraft:block_display,tag=daisukes.earth_black,distance=..0.5] run return 0
execute as @e[type=minecraft:marker,tag=daisukes.earth_placed,distance=..0.5] run return run function daisukes:modifiers/living_earth/unplace
# Falling sand or gravel: nobody broke it
execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[type=minecraft:falling_block,dx=0,dy=0,dz=0] run return 0
execute if score #holes daisukes.earth matches 400.. run return 0
function daisukes:modifiers/living_earth/new_hole
