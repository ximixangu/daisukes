# Blocks under the player's hitbox (0.6 x 0.6): one per corner, 0.15 below the feet.
# This checks the block that really holds them even when it's not a full block (slabs, stairs, soul sand...); it used
# to check 0.9 below and, on those blocks, converted the one beneath and the player didn't fall.
# Carpets and thin snow layers (under 0.15) make it check the block below, as before.
# The game holds the player while the hitbox overlaps the block by more than 0.0000001 (sneaking at the edge), so the
# corners are checked 0.00000001 from the edge: the block holding them is found, and a neighboring block that only
# touches a face (without being stood on) doesn't count
execute positioned ~0.29999999 ~-0.15 ~0.29999999 unless block ~ ~ ~ #daisukes:ice_run/non_convertible run function daisukes:modifiers/ice_run/freeze
execute positioned ~-0.29999999 ~-0.15 ~0.29999999 unless block ~ ~ ~ #daisukes:ice_run/non_convertible run function daisukes:modifiers/ice_run/freeze
execute positioned ~0.29999999 ~-0.15 ~-0.29999999 unless block ~ ~ ~ #daisukes:ice_run/non_convertible run function daisukes:modifiers/ice_run/freeze
execute positioned ~-0.29999999 ~-0.15 ~-0.29999999 unless block ~ ~ ~ #daisukes:ice_run/non_convertible run function daisukes:modifiers/ice_run/freeze
