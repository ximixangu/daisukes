# #ang (decimes de grau, qualsevol) -> #sin i #cos (deumilesimes), al grau mes proper. Formula de Bhaskara:
# sin x = 4x(180-x) / (40500 - x(180-x)), amb x entre 0 i 180 (s'equivoca menys de 2 milesimes)
scoreboard players add #ang daisukes.slimey 5
scoreboard players operation #ang daisukes.slimey /= #10 daisukes.slimey
scoreboard players operation #x daisukes.slimey = #ang daisukes.slimey
function daisukes:modifiers/slimey/math/sin
scoreboard players operation #sin daisukes.slimey = #r daisukes.slimey
scoreboard players operation #x daisukes.slimey = #ang daisukes.slimey
scoreboard players add #x daisukes.slimey 90
function daisukes:modifiers/slimey/math/sin
scoreboard players operation #cos daisukes.slimey = #r daisukes.slimey
