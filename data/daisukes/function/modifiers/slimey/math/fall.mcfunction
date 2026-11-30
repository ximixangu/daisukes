# Com al jugador que acaba de tocar a terra (des de on_land): slimey_cm, quants centimetres ha caigut segons el joc,
# arrodonit com l'estadistica. El predicat de moviment nomes compara, i es busca a mitges: #lo, fins a 40000, el mes
# gran amb fall_distance >= #lo - 0,5 cm. Si no en troba cap (#lo 0), no hi toca
scoreboard players set #lo daisukes.slimey 0
scoreboard players set #hi daisukes.slimey 40000
function daisukes:modifiers/slimey/math/fall_step
execute if score #lo daisukes.slimey matches 1.. run scoreboard players operation @s daisukes.slimey_cm = #lo daisukes.slimey
