# As the jumping player touching the ground. If not seen in the air yet (the server learns it a bit late), wait
execute if entity @s[tag=daisukes.jk_air] run return run function daisukes:modifiers/jump_king/land
execute if score @s daisukes.jk_t matches 20.. run function daisukes:modifiers/jump_king/end
