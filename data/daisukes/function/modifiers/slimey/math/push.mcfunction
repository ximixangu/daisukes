# Com al jugador: empenta #L a l'esquerra, #U amunt i #F endavant (deumilesimes, eixos locals). Cada eix fa servir
# dos encanteris: un de gruixut (nivell 128: 0; cada nivell, 0,1) i un de fi (cada nivell, 0,001)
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
