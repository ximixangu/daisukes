# As the player: push #L left, #U up and #F forward (ten-thousandths, local axes). Each axis uses two enchantments: a
# coarse one (level 128: 0; each level, 0.1) and a fine one (each level, 0.001)
scoreboard players operation #n daisukes.slimey = #L daisukes.slimey
function daisukes:modifiers/slimey/math/level
scoreboard players operation #lc daisukes.slimey = #q daisukes.slimey
scoreboard players operation #lf daisukes.slimey = #r daisukes.slimey
scoreboard players operation #n daisukes.slimey = #U daisukes.slimey
function daisukes:modifiers/slimey/math/level
scoreboard players operation #uc daisukes.slimey = #q daisukes.slimey
scoreboard players operation #uf daisukes.slimey = #r daisukes.slimey
scoreboard players operation #n daisukes.slimey = #F daisukes.slimey
function daisukes:modifiers/slimey/math/level
scoreboard players operation #fc daisukes.slimey = #q daisukes.slimey
scoreboard players operation #ff daisukes.slimey = #r daisukes.slimey
function daisukes:modifiers/slimey/math/kick
