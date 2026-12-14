# Reward of the used advancement (item_used_on_block): the game calls it when the click ends, after placed_block.
# If they just placed a block, search it now. The distances are always cleared, so the next click starts clean
advancement revoke @s only daisukes:ctrl_z/used
execute if entity @s[tag=daisukes.earth_placing] run function daisukes:modifiers/ctrl_z/finish
advancement revoke @s only daisukes:ctrl_z/where
