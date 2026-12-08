# Macro {a, b, act}. As a player on the ground: if any corner of the feet (0.6 hitbox) stands on a chosen block,
# feet/<act> happens (sizzle when the block comes up, warm during the warning, scorch while burning). Checked 0.01 below
# the feet: the block that really holds them counts (slabs, carpets, soul sand...)
$execute positioned ~0.29999999 ~-0.01 ~0.29999999 if block ~ ~ ~ $(a) run return run function daisukes:modifiers/lava_roulette/feet/$(act)
$execute positioned ~0.29999999 ~-0.01 ~0.29999999 if block ~ ~ ~ $(b) run return run function daisukes:modifiers/lava_roulette/feet/$(act)
$execute positioned ~-0.29999999 ~-0.01 ~0.29999999 if block ~ ~ ~ $(a) run return run function daisukes:modifiers/lava_roulette/feet/$(act)
$execute positioned ~-0.29999999 ~-0.01 ~0.29999999 if block ~ ~ ~ $(b) run return run function daisukes:modifiers/lava_roulette/feet/$(act)
$execute positioned ~0.29999999 ~-0.01 ~-0.29999999 if block ~ ~ ~ $(a) run return run function daisukes:modifiers/lava_roulette/feet/$(act)
$execute positioned ~0.29999999 ~-0.01 ~-0.29999999 if block ~ ~ ~ $(b) run return run function daisukes:modifiers/lava_roulette/feet/$(act)
$execute positioned ~-0.29999999 ~-0.01 ~-0.29999999 if block ~ ~ ~ $(a) run return run function daisukes:modifiers/lava_roulette/feet/$(act)
$execute positioned ~-0.29999999 ~-0.01 ~-0.29999999 if block ~ ~ ~ $(b) run return run function daisukes:modifiers/lava_roulette/feet/$(act)
