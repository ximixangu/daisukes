# As a player, at the center of the found block's top face. The roulette pointer: a frame of sparks
particle minecraft:wax_off ~0.5 ~0.05 ~0.5 0 0 0 0 1
particle minecraft:wax_off ~0.5 ~0.05 ~-0.5 0 0 0 0 1
particle minecraft:wax_off ~-0.5 ~0.05 ~0.5 0 0 0 0 1
particle minecraft:wax_off ~-0.5 ~0.05 ~-0.5 0 0 0 0 1
particle minecraft:wax_off ~0.5 ~0.05 ~ 0 0 0 0 1
particle minecraft:wax_off ~-0.5 ~0.05 ~ 0 0 0 0 1
particle minecraft:wax_off ~ ~0.05 ~0.5 0 0 0 0 1
particle minecraft:wax_off ~ ~0.05 ~-0.5 0 0 0 0 1
particle minecraft:electric_spark ~ ~0.1 ~ 0.25 0.05 0.25 0 6

# Final pick (#picking 1): this is the block that turns to lava
execute if score #picking daisukes.lava matches 1 run function daisukes:modifiers/lava_roulette/capture
return 1
