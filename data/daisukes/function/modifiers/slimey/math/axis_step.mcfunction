# Mira si la velocitat arriba a #m x 0,2 blocs/s, amb #m al mig de #lo i #hi (arrodonit amunt), i tanca la meitat que no
execute if score #lo daisukes.slimey >= #hi daisukes.slimey run return 0
scoreboard players operation #m daisukes.slimey = #lo daisukes.slimey
scoreboard players operation #m daisukes.slimey += #hi daisukes.slimey
scoreboard players add #m daisukes.slimey 1
scoreboard players operation #m daisukes.slimey /= #2 daisukes.slimey
# El llindar en decimes (#k): signe, unitats i la decima
scoreboard players operation #k daisukes.slimey = #m daisukes.slimey
scoreboard players operation #k daisukes.slimey *= #2 daisukes.slimey
data modify storage daisukes:slimey t.s set value ""
execute if score #k daisukes.slimey matches ..-1 run data modify storage daisukes:slimey t.s set value "-"
execute if score #k daisukes.slimey matches ..-1 run scoreboard players operation #k daisukes.slimey *= #-1 daisukes.slimey
scoreboard players operation #k1 daisukes.slimey = #k daisukes.slimey
scoreboard players operation #k1 daisukes.slimey /= #10 daisukes.slimey
scoreboard players operation #k daisukes.slimey %= #10 daisukes.slimey
execute store result storage daisukes:slimey t.i int 1 run scoreboard players get #k1 daisukes.slimey
execute store result storage daisukes:slimey t.f int 1 run scoreboard players get #k daisukes.slimey
scoreboard players set #ok daisukes.slimey 0
function daisukes:modifiers/slimey/math/axis_try with storage daisukes:slimey t
execute if score #ok daisukes.slimey matches 1 run scoreboard players operation #lo daisukes.slimey = #m daisukes.slimey
execute if score #ok daisukes.slimey matches 0 run scoreboard players operation #hi daisukes.slimey = #m daisukes.slimey
execute if score #ok daisukes.slimey matches 0 run scoreboard players remove #hi daisukes.slimey 1
function daisukes:modifiers/slimey/math/axis_step
