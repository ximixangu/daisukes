# As a player, at their feet. Jumps to a random spot nearby, like a chorus fruit (util/teleport): never out of the
# cave they're in nor onto the Nether roof. Used by Ender Syndrome (when hurt or eating).
# First 4 to 16 blocks away; if there's no room (a narrow tunnel...), closer, 2 to 6
function daisukes:util/teleport/random {near: 4, far: 16}
execute if score #done daisukes.tp matches 0 run function daisukes:util/teleport/random {near: 2, far: 6}
execute if score #done daisukes.tp matches 0 run return fail

# Sound where they were (~ ~ ~ is still the starting spot) and where they landed
playsound minecraft:item.chorus_fruit.teleport player @a ~ ~ ~ 1 1
execute at @s run playsound minecraft:item.chorus_fruit.teleport player @a ~ ~ ~ 1 1
