# Com al jugador: la seva velocitat en l'eix t.a. El predicat de moviment (blocs/s) nomes compara, i es busca a mitges:
# #lo, entre -300 i 300, el mes gran amb velocitat >= #lo x 0,2 blocs/s. Al final, en deumilesimes de bloc/tick i al
# mig del pas: (#lo + 0,5) x 0,2 / 20 x 10000 = #lo x 100 + 50 (fins a 3 blocs/tick)
scoreboard players set #lo daisukes.slimey -300
scoreboard players set #hi daisukes.slimey 300
function daisukes:modifiers/slimey/math/axis_step
scoreboard players operation #lo daisukes.slimey *= #100 daisukes.slimey
scoreboard players add #lo daisukes.slimey 50
