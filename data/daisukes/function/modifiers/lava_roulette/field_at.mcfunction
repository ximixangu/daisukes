# Macro {a, b, fx}: lava blocks and effect. At this point, while burning, a lava ceiling (two or three blocks above the
# feet) drips. And a lava floor (at feet level, one block higher or lower) shows the fx effect
$execute if score #phase daisukes.lava matches 3 positioned ~ ~2.5 ~ if block ~ ~ ~ $(a) if block ~ ~-1 ~ #daisukes:lava_roulette/open align xyz run particle minecraft:dripping_lava ~0.5 ~-0.05 ~0.5 0.3 0 0.3 0 1
$execute if score #phase daisukes.lava matches 3 positioned ~ ~2.5 ~ if block ~ ~ ~ $(b) if block ~ ~-1 ~ #daisukes:lava_roulette/open align xyz run particle minecraft:dripping_lava ~0.5 ~-0.05 ~0.5 0.3 0 0.3 0 1
$execute if score #phase daisukes.lava matches 3 positioned ~ ~3.5 ~ if block ~ ~ ~ $(a) if block ~ ~-1 ~ #daisukes:lava_roulette/open align xyz run particle minecraft:dripping_lava ~0.5 ~-0.05 ~0.5 0.3 0 0.3 0 1
$execute if score #phase daisukes.lava matches 3 positioned ~ ~3.5 ~ if block ~ ~ ~ $(b) if block ~ ~-1 ~ #daisukes:lava_roulette/open align xyz run particle minecraft:dripping_lava ~0.5 ~-0.05 ~0.5 0.3 0 0.3 0 1

$execute positioned ~ ~0.5 ~ if block ~ ~ ~ $(a) if block ~ ~1 ~ #daisukes:lava_roulette/open align xyz positioned ~0.5 ~1 ~0.5 run return run function daisukes:modifiers/lava_roulette/fx/$(fx)
$execute positioned ~ ~0.5 ~ if block ~ ~ ~ $(b) if block ~ ~1 ~ #daisukes:lava_roulette/open align xyz positioned ~0.5 ~1 ~0.5 run return run function daisukes:modifiers/lava_roulette/fx/$(fx)
$execute positioned ~ ~-0.5 ~ if block ~ ~ ~ $(a) if block ~ ~1 ~ #daisukes:lava_roulette/open align xyz positioned ~0.5 ~1 ~0.5 run return run function daisukes:modifiers/lava_roulette/fx/$(fx)
$execute positioned ~ ~-0.5 ~ if block ~ ~ ~ $(b) if block ~ ~1 ~ #daisukes:lava_roulette/open align xyz positioned ~0.5 ~1 ~0.5 run return run function daisukes:modifiers/lava_roulette/fx/$(fx)
$execute positioned ~ ~-1.5 ~ if block ~ ~ ~ $(a) if block ~ ~1 ~ #daisukes:lava_roulette/open align xyz positioned ~0.5 ~1 ~0.5 run return run function daisukes:modifiers/lava_roulette/fx/$(fx)
$execute positioned ~ ~-1.5 ~ if block ~ ~ ~ $(b) if block ~ ~1 ~ #daisukes:lava_roulette/open align xyz positioned ~0.5 ~1 ~0.5 run return run function daisukes:modifiers/lava_roulette/fx/$(fx)
