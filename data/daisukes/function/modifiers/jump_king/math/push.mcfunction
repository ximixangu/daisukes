# As the player: push #L left, #U up and #F forward (ten-thousandths, local axes). Each axis uses two enchantments: a
# coarse one (level 128: 0; each level, 0.1) and a fine one (each level, 0.001)
scoreboard players operation #n daisukes.jk = #L daisukes.jk
function daisukes:modifiers/jump_king/math/level
scoreboard players operation #lc daisukes.jk = #q daisukes.jk
scoreboard players operation #lf daisukes.jk = #r daisukes.jk
scoreboard players operation #n daisukes.jk = #U daisukes.jk
function daisukes:modifiers/jump_king/math/level
scoreboard players operation #uc daisukes.jk = #q daisukes.jk
scoreboard players operation #uf daisukes.jk = #r daisukes.jk
scoreboard players operation #n daisukes.jk = #F daisukes.jk
function daisukes:modifiers/jump_king/math/level
scoreboard players operation #fc daisukes.jk = #q daisukes.jk
scoreboard players operation #ff daisukes.jk = #r daisukes.jk
function daisukes:modifiers/jump_king/math/kick
