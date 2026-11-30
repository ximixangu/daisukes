# Mira si la caiguda arriba a #m - 0,5 cm, amb #m al mig de #lo i #hi (arrodonit amunt), i tanca la meitat que no
execute if score #lo daisukes.slimey >= #hi daisukes.slimey run return 0
scoreboard players operation #m daisukes.slimey = #lo daisukes.slimey
scoreboard players operation #m daisukes.slimey += #hi daisukes.slimey
scoreboard players add #m daisukes.slimey 1
scoreboard players operation #m daisukes.slimey /= #2 daisukes.slimey
# El llindar, #m - 0,5 cm = (#m - 1),5 cm, en blocs: unitats (i) i les dues xifres seguents (a, b); despres va un 5
scoreboard players operation #k daisukes.slimey = #m daisukes.slimey
scoreboard players remove #k daisukes.slimey 1
scoreboard players operation #k1 daisukes.slimey = #k daisukes.slimey
scoreboard players operation #k1 daisukes.slimey /= #100 daisukes.slimey
execute store result storage daisukes:slimey f.i int 1 run scoreboard players get #k1 daisukes.slimey
scoreboard players operation #k daisukes.slimey %= #100 daisukes.slimey
scoreboard players operation #k1 daisukes.slimey = #k daisukes.slimey
scoreboard players operation #k1 daisukes.slimey /= #10 daisukes.slimey
execute store result storage daisukes:slimey f.a int 1 run scoreboard players get #k1 daisukes.slimey
scoreboard players operation #k daisukes.slimey %= #10 daisukes.slimey
execute store result storage daisukes:slimey f.b int 1 run scoreboard players get #k daisukes.slimey
scoreboard players set #ok daisukes.slimey 0
function daisukes:modifiers/slimey/math/fall_try with storage daisukes:slimey f
execute if score #ok daisukes.slimey matches 1 run scoreboard players operation #lo daisukes.slimey = #m daisukes.slimey
execute if score #ok daisukes.slimey matches 0 run scoreboard players operation #hi daisukes.slimey = #m daisukes.slimey
execute if score #ok daisukes.slimey matches 0 run scoreboard players remove #hi daisukes.slimey 1
function daisukes:modifiers/slimey/math/fall_step
