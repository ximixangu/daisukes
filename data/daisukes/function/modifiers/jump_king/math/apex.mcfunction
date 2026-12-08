# As the player: #y, how high a jump with #v up and their gravity rises (ten-thousandths of a block). Each tick it moves
# v and then v = (v - g) x 0.98
scoreboard players set #y daisukes.jk 0
scoreboard players operation #w daisukes.jk = #v daisukes.jk
scoreboard players set #i daisukes.jk 0
execute if score #w daisukes.jk matches 1.. run function daisukes:modifiers/jump_king/math/apex_step
