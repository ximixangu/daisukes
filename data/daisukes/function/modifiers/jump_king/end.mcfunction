# As the player: the jump ends, and so does the fall forgiveness
scoreboard players set @s daisukes.jk_t 0
tag @s remove daisukes.jk_air
tag @s remove daisukes.jk_top
function daisukes:modifiers/jump_king/fall_end
