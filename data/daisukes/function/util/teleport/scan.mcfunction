# Looks for a spot to stand in this column, top to bottom (#h levels: from 1 above to 16 below the feet). Like a
# chorus fruit, it only goes down through air, never through blocks: from a pillar or a cliff it drops to the
# ground, but from a tunnel it won't appear in a cave below

# Feet inside a block: in the top two levels it may be the ceiling or a wall, so check the one below.
# Lower down it means the column is solid: no spot
execute unless block ~ ~ ~ #daisukes:teleport/clear if score #h daisukes.tp matches 17.. run return run function daisukes:util/teleport/down
execute unless block ~ ~ ~ #daisukes:teleport/clear run return fail

# Feet in air: if the head fits and the floor holds (not liquid, fire, anything harmful, or anything it would fall
# through or climb: fences, ladders, vines, crops...), jump here
execute if block ~ ~1 ~ #daisukes:teleport/clear unless block ~ ~-1 ~ #daisukes:teleport/no_floor run return run function daisukes:util/teleport/land

# Air below too: keep going down. Otherwise the floor is no good (or it doesn't fit): no spot
execute if block ~ ~-1 ~ #daisukes:teleport/clear run return run function daisukes:util/teleport/down
return fail
