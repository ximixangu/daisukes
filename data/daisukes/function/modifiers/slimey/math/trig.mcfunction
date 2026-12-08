# #ang (tenths of a degree, any) -> #sin and #cos (ten-thousandths), to the nearest degree. Bhaskara's formula:
# sin x = 4x(180-x) / (40500 - x(180-x)), with x between 0 and 180 (error under 2 thousandths)
scoreboard players add #ang daisukes.slimey 5
scoreboard players operation #ang daisukes.slimey /= #10 daisukes.slimey
scoreboard players operation #x daisukes.slimey = #ang daisukes.slimey
function daisukes:modifiers/slimey/math/sin
scoreboard players operation #sin daisukes.slimey = #r daisukes.slimey
scoreboard players operation #x daisukes.slimey = #ang daisukes.slimey
scoreboard players add #x daisukes.slimey 90
function daisukes:modifiers/slimey/math/sin
scoreboard players operation #cos daisukes.slimey = #r daisukes.slimey
