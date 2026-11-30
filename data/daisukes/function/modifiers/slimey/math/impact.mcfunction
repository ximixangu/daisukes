# Com al jugador que ha caigut #h centimetres: #V (centmilesimes) i #vy (deumilesimes), la velocitat amb que surt cap
# amunt. La caiguda, en centmilesimes: cada tick es mou u i despres u = (u + g) x 0,98, amb g la seva gravetat (amb Slow
# Falling el joc no compta la caiguda: si ara el porta, li ha arribat en acabar de caure). Si es la baixada del seu
# rebot d'abans (#chain 1), comenca alla on aquell rebot deixa de pujar; si no, des de quiet. Ha picat amb la u del
# moviment en que toca a terra: el darrer que comenca abans de #h (amb un centimetre de marge: l'estadistica va en
# centimetres, i potser no compta el darrer moviment, el que toca a terra a mitges). El slime la gira (aqui, x #power %)
# i en aquell mateix tick ja hi actuen la gravetat i el frec de l'aire
execute store result score #g daisukes.slimey run attribute @s minecraft:gravity get 100000
scoreboard players set #V daisukes.slimey 0
scoreboard players set #vy daisukes.slimey 0
execute if score #g daisukes.slimey matches ..0 run return 0
# Mes de 400 blocs ja no canvia res: ja cau a tota velocitat
execute if score #h daisukes.slimey matches 40001.. run scoreboard players set #h daisukes.slimey 40000
scoreboard players operation #lim daisukes.slimey = #h daisukes.slimey
scoreboard players operation #lim daisukes.slimey *= #1000 daisukes.slimey
scoreboard players add #lim daisukes.slimey 1000
scoreboard players set #u daisukes.slimey 0
execute if score #chain daisukes.slimey matches 1 run function daisukes:modifiers/slimey/math/apex
scoreboard players set #s daisukes.slimey 0
scoreboard players set #i daisukes.slimey 0
function daisukes:modifiers/slimey/math/impact_step
scoreboard players operation #V daisukes.slimey = #u daisukes.slimey
scoreboard players operation #V daisukes.slimey *= #power daisukes.slimey
scoreboard players operation #V daisukes.slimey /= #100 daisukes.slimey
scoreboard players operation #V daisukes.slimey -= #g daisukes.slimey
scoreboard players operation #V daisukes.slimey *= #98 daisukes.slimey
scoreboard players operation #V daisukes.slimey /= #100 daisukes.slimey
scoreboard players operation #vy daisukes.slimey = #V daisukes.slimey
scoreboard players operation #vy daisukes.slimey /= #10 daisukes.slimey
