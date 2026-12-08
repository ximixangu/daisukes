# Macro {dx, dz}. The ground of this column can be at feet level, one block higher or one lower.
# If found, mark runs at the center of its top face
$execute positioned ~$(dx) ~-0.5 ~$(dz) if block ~ ~ ~ #daisukes:lava_roulette/cursable if block ~ ~1 ~ #daisukes:lava_roulette/open align xyz positioned ~0.5 ~1 ~0.5 run return run function daisukes:modifiers/lava_roulette/mark
$execute positioned ~$(dx) ~0.5 ~$(dz) if block ~ ~ ~ #daisukes:lava_roulette/cursable if block ~ ~1 ~ #daisukes:lava_roulette/open align xyz positioned ~0.5 ~1 ~0.5 run return run function daisukes:modifiers/lava_roulette/mark
$execute positioned ~$(dx) ~-1.5 ~$(dz) if block ~ ~ ~ #daisukes:lava_roulette/cursable if block ~ ~1 ~ #daisukes:lava_roulette/open align xyz positioned ~0.5 ~1 ~0.5 run return run function daisukes:modifiers/lava_roulette/mark
return fail
