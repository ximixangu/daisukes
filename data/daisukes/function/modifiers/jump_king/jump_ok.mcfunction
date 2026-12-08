# As the player: #j, the jump strength they'd have without Jump King (ten-thousandths; normally 4199). 0: something else
# takes their jump away
attribute @s minecraft:jump_strength modifier remove daisukes:jump_king
execute store result score #j daisukes.jk run attribute @s minecraft:jump_strength get 10000
attribute @s minecraft:jump_strength modifier add daisukes:jump_king -1 add_multiplied_total
