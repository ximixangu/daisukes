# Looks for a spot to stand in this column, top to bottom (#h levels: from 1 above the feet, or 2 in water, to 16
# below). Like util/teleport/scan, but plants and other non-colliding blocks count as empty too
# (#daisukes:ender_mobs/open): it only goes down through empty space, never through blocks

# Feet inside a block: in the top levels (down to the mob's feet) it may be the ceiling, a wall or the water it swims
# in, so check the one below. Lower down it means the column is solid: no spot
execute unless block ~ ~ ~ #daisukes:ender_mobs/open if score #h daisukes.em matches 17.. run return run function daisukes:modifiers/ender_mobs/tp/down
execute unless block ~ ~ ~ #daisukes:ender_mobs/open run return fail

# Feet free: if the head fits, the floor holds (as util/teleport: no liquid, fire, cactus, fences...) and the mob fits
# (tp/fits), jump here
execute if block ~ ~1 ~ #daisukes:ender_mobs/open unless block ~ ~-1 ~ #daisukes:ender_mobs/open unless block ~ ~-1 ~ #daisukes:teleport/no_floor if function daisukes:modifiers/ender_mobs/tp/fits run return run function daisukes:modifiers/ender_mobs/tp/land

# Empty space below too: keep going down. Otherwise no spot here
execute if block ~ ~-1 ~ #daisukes:ender_mobs/open run return run function daisukes:modifiers/ender_mobs/tp/down
return fail
