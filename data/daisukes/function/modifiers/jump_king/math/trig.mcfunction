# #ang (tenths of a degree, any) -> #sin and #cos (ten-thousandths), to the nearest degree. Bhaskara's formula:
# sin x = 4x(180-x) / (40500 - x(180-x)), with x between 0 and 180 (error under 2 thousandths)
scoreboard players add #ang daisukes.jk 5
scoreboard players operation #ang daisukes.jk /= #10 daisukes.jk
scoreboard players operation #x daisukes.jk = #ang daisukes.jk
function daisukes:modifiers/jump_king/math/sin
scoreboard players operation #sin daisukes.jk = #r daisukes.jk
scoreboard players operation #x daisukes.jk = #ang daisukes.jk
scoreboard players add #x daisukes.jk 90
function daisukes:modifiers/jump_king/math/sin
scoreboard players operation #cos daisukes.jk = #r daisukes.jk
