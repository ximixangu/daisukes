# Random teleport nearby, like a chorus fruit (used by Heisenberg, Ender Syndrome and Orbital's ender orb).
# As the entity that jumps (usually a player) and at its feet:
#   execute at @s run function daisukes:util/teleport/random {near: 2, far: 8}
#
# Picks a random column between near and far blocks away (any direction; near must be smaller than far) and goes
# down it through air only, from 1 block above the feet to 16 below, until solid ground.
# Never goes through rock (from a tunnel it won't end up in a cave below or on the surface), never reaches the
# Nether roof, and avoids water, lava, fire and #daisukes:teleport/no_floor.
# Up to 20 tries. On success sets #done daisukes.tp to 1 and returns 1; with no spot, #done 0 and fails.
# Only makes the sparkles at the start: each caller does its own landing effects
scoreboard players set #done daisukes.tp 0
scoreboard players set #tries daisukes.tp 20
$function daisukes:util/teleport/try {near: $(near), far: $(far)}
execute if score #done daisukes.tp matches 1 run return 1
return fail
