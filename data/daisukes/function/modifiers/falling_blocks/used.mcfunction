# Reward of the used advancement (item_used_on_block): the game calls it when the click ends, after placed_block.
# If they just placed a block, search it now. The distances are always cleared, so the next click starts clean
advancement revoke @s only daisukes:falling_blocks/used
execute if entity @s[tag=daisukes.falling_placing] run function daisukes:modifiers/falling_blocks/finish
advancement revoke @s only daisukes:falling_blocks/where
