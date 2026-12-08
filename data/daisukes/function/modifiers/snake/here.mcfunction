# As the player: the current square (#x #y #z, in dimension #dim) becomes their last square
scoreboard players operation @s daisukes.sn_x = #x daisukes.sn
scoreboard players operation @s daisukes.sn_y = #y daisukes.sn
scoreboard players operation @s daisukes.sn_z = #z daisukes.sn
scoreboard players operation @s daisukes.sn_dim = #dim daisukes.sn
tag @s add daisukes.sn_on
